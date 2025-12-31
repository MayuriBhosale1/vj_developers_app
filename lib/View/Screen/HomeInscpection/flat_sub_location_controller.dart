import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vj_developers_app/Api/Apis/api_response.dart';
import 'package:vj_developers_app/Api/Repo/project_repo.dart';
import 'package:vj_developers_app/Api/ResponseModel/HomeInspection/offline_hqi_flate_res_model.dart';
import 'package:vj_developers_app/View/Constant/shared_prefs.dart';

class FlatSubLocationController extends GetxController {
  List<OfflineObservationData> observationList = [];

  // SubmitObservationResponseModel? submitResponse;
  List<OfflineObservationData> data = [];
  OfflineLocationData? selectedLocationData; // <-- store matched location data
  // bool isOffline = false;

  // 🔹 Search functionality
  final searchController = TextEditingController();
  List<OfflineObservationData> filteredObservationList = [];
  bool isSearching = false;

  // 🔹 Flag to prevent multiple calls
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    // Listen to search text changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.onClose();
  }

  void _onSearchChanged() {
    _performSearch();
  }

  void _performSearch() {
    if (searchController.text.isEmpty) {
      filteredObservationList = List.from(observationList);
      isSearching = false;
    } else {
      final query = searchController.text.toLowerCase();
      filteredObservationList = observationList.where((observation) {
        return (observation.name?.toLowerCase().contains(query) ?? false) ||
            (observation.description?.toLowerCase().contains(query) ?? false) ||
            (observation.issueCategoryName?.toLowerCase().contains(query) ?? false) ||
            (observation.issueTypeName?.toLowerCase().contains(query) ?? false) ||
            (observation.remark?.toLowerCase().contains(query) ?? false) ||
            (observation.impact?.toLowerCase().contains(query) ?? false) ||
            (observation.state?.toLowerCase().contains(query) ?? false) ||
            (observation.date?.toString().toLowerCase().contains(query) ?? false) ||
            (observation.targetDate?.toString().toLowerCase().contains(query) ?? false);
      }).toList();
      isSearching = true;
    }
    update();
  }

  void clearSearch() {
    searchController.clear();
    filteredObservationList = List.from(observationList);
    isSearching = false;
    update();
  }

  // Method to refresh search when data is updated
  void refreshSearch() {
    if (searchController.text.isEmpty) {
      filteredObservationList = List.from(observationList);

      isSearching = false;
    } else {
      _performSearch();
    }
  }

  Future<void> getAndStoreData({
    required int locationId,
    required String projectId,
    required String towerId,
    required String flatId,
  }) async {
    if (isLoading) {
      log('⚠ Already loading data, skipping...');
      return;
    }

    isLoading = true;
    _observationResponse = ApiResponse.loading(message: 'Loading observation data...');

    // update();

    try {
      log('📦 Checking offline data for flatId=$flatId, locationId=$locationId');

      // 🔹 Step 1: Check local storage first
      String? existingData = preferences.getString(SharedPreference.hqiFlatsOfflineData) ?? '';
      bool foundOfflineData = false;

      if (existingData.isNotEmpty) {
        try {
          List<dynamic> decodedData = jsonDecode(existingData);
          List<List<OfflineHQIData>> allOfflineData = decodedData.map((sublist) {
            if (sublist is List) {
              return sublist.map<OfflineHQIData>((item) {
                return OfflineHQIData.fromJson(Map<String, dynamic>.from(item));
              }).toList();
            }
            return <OfflineHQIData>[];
          }).toList();
          log('✅ Full offlineHQIData: ${jsonEncode(allOfflineData)}');
          // Find the location data for the specific locationId
          for (var flatList in allOfflineData) {
            for (var flat in flatList) {
              for (var loc in flat.locationData ?? []) {
                if (loc.locationId == locationId) {
                  log("✅ Found offline observation data for locationId=$locationId");

                  // Store location data in local variable
                  selectedLocationData = loc;

                  // Use OfflineObservationData directly
                  observationList = (loc.observations ?? [])
                      .map<OfflineObservationData>((e) => e is OfflineObservationData ? e : OfflineObservationData.fromJson(e))
                      .toList();

                  filteredObservationList = List.from(observationList);

                  _observationResponse = ApiResponse.complete(observationList);
                  refreshSearch(); // Refresh search with new data
                  foundOfflineData = true;
                  break;
                }
              }
              if (foundOfflineData) break;
            }
            if (foundOfflineData) break;
          }
        } catch (e) {
          log('❌ Error processing offline data: $e');
        }
      }

      // 🔹 Step 2: If no offline data found, call API
      if (!foundOfflineData) {
        log('📦 No offline data found, calling API...');

        // 🔹 REPLACED: Using new API for Home Inspection
        final request = {
          "flat_id": flatId,
          "user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0"),
        };

        final response = await ProjectRepo().getHQIFlatsOfflineRepo(body: request);

        if (response.status == "SUCCESS" && response.data != null && response.data!.isNotEmpty) {
          // Find the location data for the specific locationId
          for (var visit in response.data!) {
            for (var loc in visit.locationData ?? []) {
              if (loc.locationId == locationId) {
                log("✅ Found location data for locationId=$locationId from API");

                // Store location data in local variable
                selectedLocationData = loc;

                // Use OfflineObservationData directly
                observationList = (loc.observations ?? [])
                    .map<OfflineObservationData>((e) => e is OfflineObservationData ? e : OfflineObservationData.fromJson(e))
                    .toList();

                filteredObservationList = List.from(observationList);

                _observationResponse = ApiResponse.complete(observationList);
                refreshSearch(); // Refresh search with new data
                break;
              }
            }
          }
        } else {
          log('❌ API call failed or no data returned');
          observationList = [];
          filteredObservationList = [];
          selectedLocationData = null;
          _observationResponse = ApiResponse.error(message: 'Failed to fetch observation data');
          refreshSearch(); // Refresh search with empty data
        }
      }

      isLoading = false;

      update();
    } catch (e, stacktrace) {
      log("❌ Error fetching observation data: $e");
      log("Stacktrace: $stacktrace");
      observationList = [];
      filteredObservationList = [];
      selectedLocationData = null;
      _observationResponse = ApiResponse.error(message: e.toString());
      refreshSearch(); // Refresh search with empty data
      isLoading = false;
      update();
    }
  }

/*  getAndStoreData({
    required int locationId,
    required String projectId,
    required String towerId,
    required String flatId,
    int? visitId,
  }) {
    String? resData = preferences.getString(SharedPreference.hqiFlatsOfflineData);

    if (resData != null && resData.isNotEmpty) {
      _observationResponse = ApiResponse.loading(message: 'Loading...');
      flatVisitList.clear();
      locationdata.clear();
      update();

      try {
        List<dynamic> decodedData = jsonDecode(resData);

        // Convert JSON -> List<List<OfflineHQIData>>
        List<List<OfflineHQIData>> allOfflineData = decodedData.map((sublist) {
          if (sublist is List) {
            return sublist.map<OfflineHQIData>((item) {
              return OfflineHQIData.fromJson(Map<String, dynamic>.from(item));
            }).toList();
          }
          return <OfflineHQIData>[];
        }).toList();

        // Find the matching flat sublist
        List<OfflineHQIData>? matchedFlatList;
        for (var sublist in allOfflineData) {
          if (sublist.isNotEmpty) {
            var first = sublist.first;
            if (first.projectId.toString() == projectId && first.towerId.toString() == towerId && first.flatId.toString() == flatId) {
              matchedFlatList = sublist;
              break;
            }
          }
        }

        if (matchedFlatList != null) {
          log("✅ Found local offline data for flatId=$flatId");
          flatVisitList = matchedFlatList;

          if (visitId != null) {
            final selected = flatVisitList.firstWhere(
              (v) => v.visitId == visitId,
              orElse: () => flatVisitList.first,
            );
            locationdata = selected.locationData ?? [];
          } else {
            for (var visit in flatVisitList) {
              if (visit.locationData != null) {
                locationdata.addAll(visit.locationData!);
              }
            }
          }
          update();

          _observationResponse = ApiResponse.complete(locationdata);
        } else {
          log("⚠ No local data found for flatId=$flatId, calling API...");
          fetchObservationform(locationId: locationId);
        }
      } catch (e, st) {
        log("❌ getAndStoreData ERROR: $e");
        _observationResponse = ApiResponse.error(message: e.toString());
      }
    } else {
      log("ℹ Offline=false or no local storage, calling API...");
      fetchObservationform(locationId: locationId);
      ;
    }
  }*/

  ApiResponse _observationResponse = ApiResponse.initial(message: 'Initialization');
  ApiResponse get observationResponse => _observationResponse;

  Future<void> fetchObservationform({
    required int locationId,
    required int flatId,
    required bool isFlatExistOffline,
    // int observationId = 0,
    required int observationId,
  }) async {
    _observationResponse = ApiResponse.loading(message: 'Loading observation data...');
    log('🔹 fetchObservationform called with locationId=$locationId, flatId=$flatId, isFlatExistOffline=$isFlatExistOffline');
    update();

    try {
      int? finalFlatId = flatId;

      if (finalFlatId == null) {
        log('⚠ flatId not provided');
        _observationResponse = ApiResponse.error(message: 'flatId is required if isFlatExistOffline is not mapped');
        update();
        return;
      }

      // ------------------------
      // Load pending offline observations if flat exists locally
      // ------------------------
      List<Map<String, dynamic>> pendingObservations = [];
      if (isFlatExistOffline) {
        String? existingData = preferences.getString(SharedPreference.hqiFlatsOfflineData) ?? '';
        if (existingData.isNotEmpty) {
          try {
            var allOfflineData = jsonDecode(existingData) as List<dynamic>;
            for (var flatList in allOfflineData) {
              for (var siteVisit in flatList) {
                for (var location in siteVisit['location_data'] ?? []) {
                  for (var obs in location['observations'] ?? []) {
                    if (obs['is_newly_added'] == true || obs['is_updated'] == true) {
                      pendingObservations.add(obs);
                    }
                  }
                }
              }
            }
          } catch (e) {
            log('❌ Error decoding existing offline data: $e');
          }
        }
      }

      // ------------------------
      // Call API
      // ------------------------
      final request = {
        "flat_id": finalFlatId,
        "user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0"),
      };
      log('🔹 Calling API with request: $request');

      OfflineHqiFlateResponseModel response = await ProjectRepo().getHQIFlatsOfflineRepo(body: request);
      log('🔹 API response received with status: ${response.status}');

      if (response.status == "SUCCESS" && response.data != null && response.data!.isNotEmpty) {
        if (isFlatExistOffline) {
          // ------------------------
          // Merge pending offline observations into API response
          // ------------------------
          for (var flatList in response.data!) {
            if (flatList.flatId != finalFlatId) continue;

            for (var location in flatList.locationData ?? []) {
              // Filter pending observations for this location
              final locationPendingObs = pendingObservations.where((obs) {
                if (obs['location_id'] != location.locationId) return false;
                // Only remove current observation if observationId is valid (>0)
                if ((observationId ?? 0) > 0) {
                  return obs['observation_id'] != observationId;
                }
                return true;
              }).toList();

              // Remove old versions of pending observations from API response
              if ((observationId ?? 0) > 0) {
                for (var obs in locationPendingObs) {
                  location.observations?.removeWhere((o) => o.observationId == obs['observation_id']);
                }
              }

              // Add pending observations
              location.observations?.addAll(locationPendingObs.map((e) => OfflineObservationData.fromJson(e)).toList());

              log('🔹 Merged ${locationPendingObs.length} pending observations into location ${location.locationId}');
            }
          }

          // ------------------------
          // Update localStorage with merged data
          // ------------------------
          String? existingOfflineData = preferences.getString(SharedPreference.hqiFlatsOfflineData) ?? '';
          List allOfflineData = existingOfflineData.isNotEmpty ? jsonDecode(existingOfflineData) : [];

          bool flatUpdated = false;
          for (int i = 0; i < allOfflineData.length; i++) {
            if (allOfflineData[i].isNotEmpty && allOfflineData[i].first['flat_id'] == finalFlatId) {
              allOfflineData[i] = response.data!;
              flatUpdated = true;
              break;
            }
          }

          if (!flatUpdated) {
            allOfflineData.add(response.data!);
          }

          await preferences.putString(SharedPreference.hqiFlatsOfflineData, jsonEncode(allOfflineData));
          log('✅ Offline data updated successfully for flatId=$finalFlatId');
        }

        // ------------------------
        // Set selected location data for UI
        // ------------------------
        bool locationFound = false;
        for (var flatList in response.data!) {
          for (var loc in flatList.locationData ?? []) {
            if (loc.locationId == locationId) {
              selectedLocationData = loc;
              observationList = (loc.observations ?? [])
                  .map<OfflineObservationData>((e) => e is OfflineObservationData ? e : OfflineObservationData.fromJson(e))
                  .toList();
              filteredObservationList = List.from(observationList);
              _observationResponse = ApiResponse.complete(observationList);
              refreshSearch();
              locationFound = true;
              log('✅ Location data set for locationId=$locationId with ${observationList.length} observations');
              break;
            }
          }
          if (locationFound) break;
        }

        if (!locationFound) {
          log('⚠ Location data not found in API response for locationId=$locationId');
          _observationResponse = ApiResponse.error(message: 'Location data not found');
        }
      } else {
        log('⚠ API returned no data for flatId=$finalFlatId');
        _observationResponse = ApiResponse.error(message: 'No observation data found');
      }

      update();
    } catch (e, stacktrace) {
      log("❌ Error fetching observation data: $e");
      log("Stacktrace: $stacktrace");
      _observationResponse = ApiResponse.error(message: e.toString());
      update();
    }
  }

  ///
  /* Future<void> fetchObservationform({required int locationId, int? flatId}) async {
    _observationResponse = ApiResponse.loading(message: 'Loading observation data...');

    try {
      // If flatId is provided directly, use it; otherwise search in localStorage
      int? finalFlatId = flatId;

      if (finalFlatId == null) {
        // We need flat_id to call the API, but we only have locationId
        // We need to get the flat_id from the locationId or modify the method signature
        // For now, let's try to get it from the existing offline data
        String? existingData = preferences.getString(SharedPreference.hqiFlatsOfflineData) ?? '';

        if (existingData.isNotEmpty) {
          try {
            List<dynamic> decodedData = jsonDecode(existingData);
            List<List<OfflineHQIData>> allOfflineData = decodedData.map((sublist) {
              if (sublist is List) {
                return sublist.map<OfflineHQIData>((item) {
                  return OfflineHQIData.fromJson(Map<String, dynamic>.from(item));
                }).toList();
              }
              return <OfflineHQIData>[];
            }).toList();

            // Find the flat_id for this locationId
            for (var flatList in allOfflineData) {
              for (var flat in flatList) {
                for (var location in flat.locationData ?? []) {
                  if (location.locationId == locationId) {
                    finalFlatId = flat.flatId;
                    break;
                  }
                }
                if (finalFlatId != null) break;
              }
              if (finalFlatId != null) break;
            }
          } catch (e) {
            log('❌ Error decoding offline data: $e');
          }
        }
      }

      if (finalFlatId == null) {
        log('❌ Could not find flat_id for locationId: $locationId');
        _observationResponse = ApiResponse.error(message: 'Could not determine flat for this location');
        update();
        return;
      }

      final request = {"flat_id": finalFlatId, "user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0")};

      OfflineHqiFlateResponseModel response = await ProjectRepo().getHQIFlatsOfflineRepo(body: request);

      if (response.status == "SUCCESS" && response.data != null && response.data!.isNotEmpty) {
        // Find the location data for the specific locationId
        for (var visit in response.data!) {
          for (var loc in visit.locationData ?? []) {
            if (loc.locationId == locationId) {
              log("✅ Found location data for locationId=$locationId from API");

              // Store location data in local variable
              selectedLocationData = loc;

              // Use OfflineObservationData directly
              observationList = (loc.observations ?? [])
                  .map<OfflineObservationData>((e) => e is OfflineObservationData ? e : OfflineObservationData.fromJson(e))
                  .toList();

              filteredObservationList = List.from(observationList);

              _observationResponse = ApiResponse.complete(observationList);
              refreshSearch(); // Refresh search with new data
              break;
            }
          }
        }
      } else {
        observationList = [];
        _observationResponse = ApiResponse.error(message: 'No observation data found');
      }

      */ /*   if (response.data != null && response.data!.isNotEmpty) {
        observationList = response.data!;
        _observationResponse = ApiResponse.complete(response);
        update();
      } else {
        observationList = [];
        _observationResponse = ApiResponse.error(message: 'No observation data found');
      }*/ /*
      update();
    } catch (e, stacktrace) {
      log("Error fetching observation data: $e");
      log("Stacktrace: $stacktrace");
      _observationResponse = ApiResponse.error(message: e.toString());
    }
    update();
  }*/

  /// Working

/*Future<void> fetchObservationform({required int locationId, required int flatId, required bool isFlatExistOffline}) async {
    _observationResponse = ApiResponse.loading(message: 'Loading observation data...');
    log('🔹 fetchObservationform called with locationId=$locationId, flatId=$flatId, isFlatExistOffline=$isFlatExistOffline');
    update();

    try {
      // Determine flatId
      int? finalFlatId = flatId;

      if (finalFlatId == null) {
        log('⚠ flatId not provided, using locationId mapping is skipped because isFlatExistOffline is provided externally');
        _observationResponse = ApiResponse.error(message: 'flatId is required if isFlatExistOffline is not mapped');
        update();
        return;
      }

      // Prepare request
      final request = {
        "flat_id": finalFlatId,
        "user_id": int.parse(preferences.getString(SharedPreference.userId) ?? "0"),
      };
      log('🔹 Calling API with request: $request');

      // Call API
      OfflineHqiFlateResponseModel response = await ProjectRepo().getHQIFlatsOfflineRepo(body: request);
      log('🔹 API response received with status: ${response.status}');

      if (response.status == "SUCCESS" && response.data != null && response.data!.isNotEmpty) {
        if (isFlatExistOffline) {
          // Load existing offline data
          String? existingData = preferences.getString(SharedPreference.hqiFlatsOfflineData) ?? '';
          List<List<OfflineHQIData>> allOfflineData = [];

          if (existingData.isNotEmpty) {
            try {
              var decoded = jsonDecode(existingData);
              allOfflineData = decoded.map<List<OfflineHQIData>>((sublist) {
                if (sublist is List) {
                  return sublist.map<OfflineHQIData>((item) {
                    return OfflineHQIData.fromJson(Map<String, dynamic>.from(item));
                  }).toList();
                }
                return <OfflineHQIData>[];
              }).toList();
            } catch (e) {
              log('❌ Error decoding existing offline data: $e');
            }
          }

          // Update the existing flat data
          for (int i = 0; i < allOfflineData.length; i++) {
            if (allOfflineData[i].isNotEmpty && allOfflineData[i].first.flatId == finalFlatId) {
              log('🔄 Flat exists offline. Updating offline data for flatId=$finalFlatId');
              allOfflineData[i] = response.data!;
              break;
            }
          }

          // Save updated offline data
          await preferences.putString(SharedPreference.hqiFlatsOfflineData, jsonEncode(allOfflineData));
          log('✅ Offline data updated successfully for flatId=$finalFlatId');
        } else {
          log('ℹ Flat does not exist offline. Skipping localStorage update, using API response only.');
        }

        // Get location data from API response
        bool locationFound = false;
        for (var flatList in response.data!) {
          for (var loc in flatList.locationData ?? []) {
            if (loc.locationId == locationId) {
              selectedLocationData = loc;
              observationList = (loc.observations ?? [])
                  .map<OfflineObservationData>((e) => e is OfflineObservationData ? e : OfflineObservationData.fromJson(e))
                  .toList();
              filteredObservationList = List.from(observationList);
              _observationResponse = ApiResponse.complete(observationList);
              refreshSearch();
              locationFound = true;
              log('✅ Location data set for locationId=$locationId with ${observationList.length} observations');
              break;
            }
          }
          if (locationFound) break;
        }

        if (!locationFound) {
          log('⚠ Location data not found in API response for locationId=$locationId');
          _observationResponse = ApiResponse.error(message: 'Location data not found');
        }
      } else {
        log('⚠ API returned no data for flatId=$finalFlatId');
        _observationResponse = ApiResponse.error(message: 'No observation data found');
      }

      update();
    } catch (e, stacktrace) {
      log("❌ Error fetching observation data: $e");
      log("Stacktrace: $stacktrace");
      _observationResponse = ApiResponse.error(message: e.toString());
      update();
    }
  }*/
}

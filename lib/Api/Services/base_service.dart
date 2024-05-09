class ApiRouts {
  /// BASE URL

  /// TEST

  // static String databaseName = 'vjtest1';
  // static String base = 'http://167.71.233.13:8080/';

  /// LIVE

  static String databaseName = 'qualityapp';
  static String base = 'http://167.71.233.13:8069/';
  static String baseUrl = '${base}session/auth';

  /// APIS
  static String loginAPI = '$baseUrl/login';
  static String registerAPI = '$baseUrl/signup';
  static String logOutAPI = '$baseUrl/logout';
  static String getAssignedProject = '$baseUrl/get/assigned/projects';
  static String projectDetails = '$baseUrl/get/project_info';
  static String towerInfoCheckList = '$baseUrl/get/checklist/tower';
  static String getFlatFloor = '$baseUrl/get/flat/floor';
  static String getFlatActivity = '$baseUrl/get/flat/activites';
  static String getFloorActivity = '$baseUrl/get/floor/activites';
  static String getCheckListByActivity = '$baseUrl/get/checklist';
  static String updateCheckerData = '$baseUrl/checker/checklist/update';
  static String updateMakerData = '$baseUrl/maker/checklist/update';
  static String updateApproverData = '$baseUrl/approver/checklist/update';
  static String rejectMakerData = '$baseUrl/checker/checklist/reject';
  static String rejectCheckerData = '$baseUrl/approver/checklist/reject';
  static String oneSignal = '${base}onesignal/my_endpoint';
  static String notification = '${base}get/user/notifications';
  // static String offlineGetAllProject = '${base}get/all/projects';
  // static String offlineGetAllProjectTowerChecklist = '${base}get/all/projects/towers/checklist';
  // static String offlineGetAllProjectFlatFloor = '${base}get/all/projects/flats/floors';
  static String projectChecklistByAc = '${base}get/activity/details';
  // static String userLocation = '$baseUrl/update/user/location';
  static String offlineProject = '$baseUrl/get/projects/offline';
  static String offlineTower = '$baseUrl/get/tower/offline';
  static String offlineFlat = '$baseUrl/get/flats/offline';
  static String offlineFloor = '$baseUrl/get/floors/offline';
  static String offlineFlatActivity = '$baseUrl/get/flats/activities/offline';
  static String offlineFloorActivity = '$baseUrl/get/floors/activities/offline';
  static String offlineFloorActivityType = '$baseUrl/get/floors/activities/types/offline';
  static String offlineFlatActivityType = '$baseUrl/get/flats/activities/types/offline';

  /// NC

  static String ncProjectData = '$baseUrl/get/project/nc';
  static String ncTowerData = '$baseUrl/get/project/tower_floor/nc';
  static String ncFloorData = '$baseUrl/get/tower/floor/nc';
  static String ncFloorAcData = '$baseUrl/get/floor/activity/nc';
  static String ncFloorAcTypeData = '$baseUrl/get/floor/activity_type/nc';
  static String ncFloorChecklistData = '$baseUrl/get/floor/checklist/nc';
  static String ncFlatData = '$baseUrl/get/tower/flat/nc';
  static String ncFlatAcData = '$baseUrl/get/flat/activity/nc';
  static String ncFlatAcTypeData = '$baseUrl/get/flat/activity_type/nc';
  static String ncFlatChecklistData = '$baseUrl/get/flat/checklist/nc';

  static String duplicateActivity = '$baseUrl/duplicate/activities/create';
  static String deleteActivity = '$baseUrl/delete/activity';
}

class ApiRouts {
  /// BASE URL

  /// TEST

  // static String databaseName = 'vj';
  // static String base = 'http://146.190.140.251:8069/';

  /// LIVE

 static String databaseName = 'qualityapp';
static String base = 'http://167.71.233.13:8069/';
  static String baseUrl = '${base}session/auth';

  /// APIS
  static String loginAPI = '$baseUrl/login';
  
  static String registerAPI = '$baseUrl/signup'; 
  static String logOutAPI = '$baseUrl/logout';
  static String getAssignedProject = '$baseUrl/get/assigned/projects';
  static String changePassword = '$baseUrl/change_password';

  ///
  static String getMaterialInspection = '$baseUrl/get/material/inspection';
  static String projectDetails = '$baseUrl/get/project_info';
  static String towerInfoCheckList = '$baseUrl/get/checklist/tower';
  static String getFlatFloor = '$baseUrl/get/flat/floor';
  static String getCommonActivityData = '$baseUrl/get/activity/common';
  static String getCommonActivityTypeData = '$baseUrl/get/checklist';
  static String getDevelopmentActivityData =
      '$baseUrl/get/activity/development';

  static String getFlatActivity = '$baseUrl/get/flat/activites';
  static String getFloorActivity = '$baseUrl/get/floor/activites';
  static String getCheckListByActivity = '$baseUrl/get/checklist';
  static String getMaterialInspectionCheckList = '$baseUrl/get/mi/checklist';
  static String createMaterialInspection =
      '$baseUrl/create/material/inspection';
  static String deleteMaterialInspection = '$baseUrl/delete/mi';
  static String replicateMaterialInspection = '$baseUrl/replicate/mi';

  ///----
  static String updateMaterialInspection = '$baseUrl/update/mi';
  static String updateCheckerData = '$baseUrl/checker/checklist/update';
  static String updateMakerData = '$baseUrl/maker/checklist/update';
  static String updateApproverData = '$baseUrl/approver/checklist/update';
  static String rejectMakerData = '$baseUrl/checker/checklist/reject';
  static String rejectCheckerData = '$baseUrl/approver/checklist/reject';
  static String oneSignal = '${base}onesignal/my_endpoint';
  static String notification = '${base}get/user/notifications';
  static String projectChecklistByAc = '${base}get/activity/details';
  // static String userLocation = '$baseUrl/update/user/location';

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

  static String duplicateActivityForCommonAndDevelopment = '$baseUrl/create/replicate/activitie/common/development';
  static String getCheckListByActivityForCAndD = '$baseUrl/';

  ///---
  static String updateMaker = '$baseUrl/maker/mi/update';
  static String updateChecker = '$baseUrl/checker/mi/update';
  static String updateApprover = '$baseUrl/approver/mi/update';
  static String rejectChecker = '$baseUrl/checker/mi/reject';
  static String rejectApprover = '$baseUrl/approver/mi/reject';

  ///Report
  static String getTower = '$baseUrl/get/towers';
  static String addCheckReport = '$baseUrl/create/training/report';
  static String getReport = '$baseUrl/get/training/report';
  static String updateReport = '$baseUrl/update/training/report';

  /// get/material/inspection
  static String getMaterialProject = '$baseUrl/get/business/unit';
  static String getMaterialSupplierName = '$baseUrl/get/ledger/description';
 // static String getMaterialquantity = '$baseUrl/get/poline/qty';
  static String getMaterialdescription = '$baseUrl/get/poline/material/description';
  static String getUomCode = '$baseUrl/get/poline/uomcode';
  static String getDocumentNo = '$baseUrl/get/po/docno';
  static String getPendingQuantity = '$baseUrl/get/'; 
  static String getFinalQuantity = '$baseUrl/get/';

}

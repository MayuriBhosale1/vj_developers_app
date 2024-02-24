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
  static String offlineGetAllProject = '${base}get/all/projects';
  static String offlineGetAllProjectTowerChecklist =
      '${base}get/all/projects/towers/checklist';
  static String offlineGetAllProjectFlatFloor =
      '${base}get/all/projects/flats/floors';
  static String projectChecklistByAc = '${base}get/activity/details';
  static String userLocation = '$baseUrl/update/user/location';
}

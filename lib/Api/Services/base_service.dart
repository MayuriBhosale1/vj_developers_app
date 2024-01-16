class ApiRouts {
  static String baseUrl = 'http://167.71.233.13:8069/session/';

  static String loginAPI = '${baseUrl}auth/login';
  static String registerAPI = '${baseUrl}auth/signup';
  static String logOutAPI = '${baseUrl}auth/logout';
  static String getAssignedProject = '${baseUrl}auth/get/assigned/projects';
  static String projectDetails = '${baseUrl}auth/get/project_info';
  static String towerInfoCheckList = '${baseUrl}auth/get/checklist/tower';
  static String getFlatFloor = '${baseUrl}auth/get/flat/floor';
  static String getFlatActivity = '${baseUrl}auth/get/flat/activites';
  static String getFloorActivity = '${baseUrl}auth/get/floor/activites';
  static String getCheckListByActivity = '${baseUrl}auth/get/checklist';
  static String updateCheckerData = '${baseUrl}auth/checker/checklist/update';
  static String updateMakerData = '${baseUrl}auth/maker/checklist/update';
  static String updateApproverData = '${baseUrl}auth/approver/checklist/update';
  static String rejectMakerData = '${baseUrl}auth/checker/checklist/reject';
  static String rejectCheckerData = '${baseUrl}auth/approver/checklist/reject';
  static String oneSignal = 'http://167.71.233.13:8069/onesignal/my_endpoint';
}

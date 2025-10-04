class ApiConfig {
  static const baseUrl = 'https://cherlish.com/api/api/';
  // static const baseUrl = 'https://9fe9-115-246-88-218.ngrok-free.app/api/' ;
  // static const baseUrl = 'http://13.51.245.150:8899/api/' ;

  static const chatBaseUrl = 'http://13.51.245.150:8899/';
  // static const chatBaseUrl = 'https://cherlish.com/'  ;
  static const imageUrl = 'https://d33kyxahy8gq3u.cloudfront.net/dating/';

  static const firebaseServerKey = '';

  static const fcmUrl = '';

  static const signUp = '${baseUrl}user/auth/sign-up';

  static const socialSignUpUrl = '${baseUrl}user/auth/social-signup';
  static const checkMobileNumber = '${baseUrl}user/auth/check-phone-number';

  static const verifyOtpForEditContact = '${baseUrl}user/auth/verify-otp-phone';

  static const verifySingUpOtp = '${baseUrl}user/auth/verify-singup-otp';

  static const setUpdateProfile = '${baseUrl}user/auth/update-profile';

  static const hideUserProfile = '${baseUrl}user/auth/hide-user';

  static const userFiles = '${baseUrl}user/auth/user-files';

  static const transactionsCreate = '${baseUrl}user/transactions/create';

  static const subscriptions =
      '${baseUrl}user/subscriptions/getall-subscriptions';

  static const login = '${baseUrl}user/auth/login';

  static const logout = '${baseUrl}user/auth/user-logout';

  static const forgotPassword = '${baseUrl}user/auth/forgot-password';

  static const notificationCount = '${baseUrl}user/notification/get-count';

  static const forgotVerifyOtp = '${baseUrl}user/auth/verify-otp';

  static const resetPassword = '${baseUrl}user/auth/reset-password';

  static const changePassword = '${baseUrl}user/auth/change-password';

  static const accountDelete = '${baseUrl}user/auth/user-remove';

  static const getOwnProfile = '${baseUrl}user/auth/user-own-profile';

  static const swipeCountReset = '${baseUrl}user/auth/update_swipeCount';

  static const applyCoupon = '${baseUrl}user/coupons/apply-coupon';

  static const usersList = '${baseUrl}user/auth/users-list';

  static const locationUpdate = '${baseUrl}user/auth/location-update';

  static const subscriptionsDetails =
      '${baseUrl}user/subscriptions/get-details/';

  static const guestUserList = '${baseUrl}user/auth/guest-user-list?';

  static const guestUserDetails = '${baseUrl}user/auth/get-profile/';

  static const couponList = '${baseUrl}user/coupons/list';

  static const profileTag = '${baseUrl}common/get-profiletags';

  static const aboutUs = '${baseUrl}common/content/about-us';

  static const privacyPolicy = '${baseUrl}common/content/privacy-policy';

  static const termsConditions = '${baseUrl}common/content/terms-conditions';

  static const gender = '${baseUrl}common/gender';

  static const interest = '${baseUrl}common/interest';

  static const nativeLanguage = '${baseUrl}common/native-language';

  static const skinColor = '${baseUrl}common/skin-color';

  static const fileUpload = '${baseUrl}common/file-upload';

  static const maritalUrl = '${baseUrl}common/marital';

  static const userGetProfileDetails = '${baseUrl}user/auth/get-profile/';

  static const submitAnswer = '${baseUrl}user/question/submit-answer';

  static const createPaymentIntent =
      '${baseUrl}user/transactions/create-payment-intent';

  static const questionList = '${baseUrl}user/question/list';

  static const clearChat = '${baseUrl}user/chat/clear-chat';

  static const chatReportUser = '${baseUrl}user/chat/report-user';

  static const chatBlockUser = '${baseUrl}user/chat/block-user';

  static const questionRandom = '${baseUrl}user/question/random';

  static const notificationList = '${baseUrl}user/notification/list?page=';

  static const notificationAllRead = '${baseUrl}user/notification/read';

  static const notificationAllDelete = '${baseUrl}user/notification/delete';

  static const notificationNearBy = '${baseUrl}user/notification/nearby-list';

  static const likeCreate = '${baseUrl}user/like/create';

  static const userLikeList = '${baseUrl}user/like/list';

  static const likeList = '${baseUrl}user/like/liked-users?page=';

  static const updateLocation = '${baseUrl}user/auth/update-profile';

  static const removeLiked = '${baseUrl}user/like/remove-liked/';

  static const religionUrl = '${baseUrl}common/religion';

  static const qualificationUrl = '${baseUrl}common/qualification';

  static const professionUrl = '${baseUrl}common/profession';

  static const allCategoryListUrl = '${baseUrl}common/all-list';

  static const bannerUrl = '${baseUrl}common/banner';
  static const tokenGenerateUrl = '${baseUrl}user/auth/get-agora-token/';
  static const validateReceipt = '$baseUrl/common/validate-receipt';
}

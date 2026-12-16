class ApiConstants {
  static const String baseUrl = String.fromEnvironment(
    'VY_API_URL',
    defaultValue: 'https://vyorld.com/api',
  );

  // Auth
  static const String login = '/auth/login';
  static const String refresh = '/auth/refresh';

  // Public
  static const String items = '/items';
  static const String designers = '/designers';
  static const String selectionsPublic = '/selections/public';
  static const String articlesPublic = '/article/public';
  static const String homePage = '/pages/home';
  static const String marketplace = '/mainpage/marketplace';
}

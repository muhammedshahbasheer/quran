class ApiConstants {
  static const String baseurl="https://api.alquran.cloud/v1/";
  static const String surah="$baseurl/surah";
  static String ayath(int number) => "$baseurl/surah/$number";
}
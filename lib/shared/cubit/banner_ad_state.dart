abstract class BannerAdState {}

class BannerAdInitial extends BannerAdState {}

class BannerAdLoaded extends BannerAdState {}

class BannerAdFailed extends BannerAdState {
  final String error;
  BannerAdFailed(this.error);
}
class BannerAdError extends BannerAdState {
  final String message;
  BannerAdError(this.message);
}
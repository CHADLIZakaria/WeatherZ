import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'banner_ad_state.dart';

class BannerAdCubit extends Cubit<BannerAdState> {
  BannerAdCubit() : super(BannerAdInitial());

  BannerAd? _bannerAd;
  BannerAd? get bannerAd => _bannerAd;

  Future<void> loadBannerAd(BuildContext context) async {
    final width = MediaQuery.of(context).size.width.truncate();
    final AnchoredAdaptiveBannerAdSize? adSize =
        await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width);

    if (adSize == null) {
      emit(BannerAdError('Failed to get adaptive banner size.'));
      return;
    }

    final banner = BannerAd(
      size: adSize,
      adUnitId: dotenv.env['ADMOB_BANNER_UNIT_ID'] ?? '',
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          _bannerAd = ad as BannerAd;
          emit(BannerAdLoaded());
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          ad.dispose();
          emit(BannerAdError(error.message));
        },
      ),
    );

    await banner.load();
  }

  @override
  Future<void> close() {
    _bannerAd?.dispose();
    return super.close();
  }
}

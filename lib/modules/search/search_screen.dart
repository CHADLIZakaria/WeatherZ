import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/layouts/cubit/states.dart';
import 'package:weather/l10n/app_localizations.dart';
import '../../layouts/cubit/cubit.dart';
import '../../shared/components/components.dart';

class SearchScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherCubit, WeatherStates>(
      builder: (BuildContext context, WeatherStates state) {
        WeatherCubit cubit = WeatherCubit.get(context);
        AppLocalizations appLocalizations = AppLocalizations.of(context)!;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            children: [
              defaultFormField(
                label: appLocalizations.search,
                prefixIcon: CupertinoIcons.search,
                onSubmit: (String value) {
                  cubit.getSearch(keyword: value);
                },
                hindText: appLocalizations.hint_search,
                textController: searchController
              ),
              const SizedBox(height: 10,),
              if(cubit.searchModel != null)
                Container(
                  constraints: const BoxConstraints(
                    maxHeight: 400,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Color(0xffEEF0F3).withValues(alpha: 0.9),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          child: buildLocationComponent(model: cubit.searchModel![index],context: context, isLast: false));
                    },
                    itemCount: cubit.searchModel!.length,
                    separatorBuilder: (context, index) => separator(),
                  ),
                )
            ],
          ),
        );
      },
      listener: (BuildContext context, WeatherStates state) {  },
    );
  }

}
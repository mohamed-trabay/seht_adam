import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unique_supplement/core/localization/language_cubit/language_cubit.dart';
import 'package:unique_supplement/core/widgets/custom_error_message.dart';
import 'package:unique_supplement/core/widgets/custom_loading_indicator.dart';
import 'package:unique_supplement/features/home/presentation/viwes/widgets/custom_item.dart';
import 'package:unique_supplement/features/store/presentation/manger/filtered_product_cubit/filtered_product_cubit.dart';

class StoreList extends StatelessWidget {
  const StoreList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FilteredProductCubit, FilteredProductState>(
      listener: (context, state) {
        context.read<LanguageCubit>().stream.listen((langState) {
          if (langState is LanguageChanged) {
            // ignore: use_build_context_synchronously
            context.read<FilteredProductCubit>().fetchFilteredProducts();
          }
        });
      },

      builder: (context, state) {
        if (state is FilteredProductsSuccess) {
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              return CustomItem(productModel: state.products[index]);
            },
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16.h,
              crossAxisSpacing: 17.w,
              childAspectRatio: 2.6.w / 4.h,
            ),
          );
        } else if (state is FilteredProductsFailure) {
          return CustomErrorWidget(errMessage: state.errMessage);
        } else {
          return GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: 6,
            itemBuilder: (context, index) {
              return const CustomLoadingIndicator();
            },
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 17,
              childAspectRatio: 2.4 / 4,
            ),
          );
        }
      },
    );
  }
}

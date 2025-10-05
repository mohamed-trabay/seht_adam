import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unique_supplement/core/localization/app_localizations.dart';
import 'package:unique_supplement/core/utiles/app_colors.dart';
import 'package:unique_supplement/core/utiles/styles.dart';
import 'package:unique_supplement/features/cart/presentation/manger/cubit/cart_cubit.dart';
import 'package:unique_supplement/features/fav/presentation/manger/fav_cubit/fav_cubit.dart';

class AddAllToCartButton extends StatelessWidget {
  const AddAllToCartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return BlocBuilder<FavCubit, FavState>(
      builder: (context, state) {
        if (state is FavoritesSuccess && state.favorites.isNotEmpty) {
          return SizedBox(
            height: 50.h,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.corePrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              onPressed: () {
                context.read<CartCubit>().addMultipleToCart(state.favorites);

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(lang.allAdded)));
              },
              child: Text(
                lang.addAllToCart,
                style: Styles.textStyle22.copyWith(color: Colors.white),
              ),
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}

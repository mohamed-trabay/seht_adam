import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unique_supplement/core/utiles/api_keys.dart';
import 'package:unique_supplement/features/cart/data/models/cart_model.dart';
import 'package:unique_supplement/features/cart/presentation/manger/cubit/cart_cubit.dart';
import 'package:unique_supplement/features/home/presentation/viwes/widgets/custom_buttom.dart';
import 'package:unique_supplement/features/payment/presentation/mander/order_cubit/order_cubit.dart';
import 'package:unique_supplement/features/payment/presentation/mander/paymob_manager.dart';
import 'package:unique_supplement/features/payment/presentation/views/widgets/payment_page.dart';
import 'package:unique_supplement/features/drawer/data/models/user_info_model.dart';
import 'package:unique_supplement/features/drawer/presentation/manger/user_cubit/user_cubit.dart';
import 'package:unique_supplement/features/cart/presentation/view/widgets/custom_text_form_field.dart';
import 'package:unique_supplement/core/utiles/app_strings.dart';

class UserDetailsForm extends StatefulWidget {
  const UserDetailsForm({super.key, required this.amount});
  final double amount;

  @override
  State<UserDetailsForm> createState() => _UserDetailsFormState();
}

class _UserDetailsFormState extends State<UserDetailsForm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final whatsappController = TextEditingController();
  final addressController = TextEditingController();
  final countryController = TextEditingController();
  final cityController = TextEditingController();
  final streetController = TextEditingController();
  final buildingController = TextEditingController();
  final apartmentController = TextEditingController();
  final floorController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final cubit = context.read<UserCubit>();
      await cubit.loadUser();
      final state = cubit.state;
      if (state is UserLoaded) {
        final user = state.user;
        setState(() {
          firstNameController.text = user.firstName;
          lastNameController.text = user.lastName;
          emailController.text = user.email;
          phoneController.text = user.phone;
          whatsappController.text = user.whatsapp;
          addressController.text = user.address;
          countryController.text = user.country;
          cityController.text = user.city;
          streetController.text = user.street;
          buildingController.text = user.building;
          apartmentController.text = user.apartment;
          floorController.text = user.floor;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrderCubit, OrderState>(
      listener: (context, state) async {
        if (state is OrderLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(child: CircularProgressIndicator()),
          );
        } else if (state is OrderSuccess) {
          Navigator.pop(context);
          final orderId = state.orderId.toString();
          final totalAmount = state.totalAmount;

          try {
            final paymentKey = await PaymobManager().getPaymentKey(
              amount: totalAmount,
              integrationId: ApiKeys.integrationIdCard,
              orderId: orderId,
            );
            final iframeUrl = PaymobManager().buildIframeUrl(paymentKey);
            Navigator.push(
              // ignore: use_build_context_synchronously
              context,
              MaterialPageRoute(
                builder:
                    (_) => PaymentPage(
                      iframeUrl: iframeUrl,
                      amount: totalAmount,
                      orderId: orderId,
                    ),
              ),
            );
          } catch (e) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('خطأ في بدء الدفع: $e')));
          }
        } else if (state is OrderError) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('خطأ في إنشاء الطلب: ${state.message}')),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FormTextField(
                label: AppStrings.firstName,
                controller: firstNameController,
                validator:
                    (v) =>
                        v == null || v.isEmpty
                            ? AppStrings.enterFirstName
                            : null,
              ),
              SizedBox(height: 20.h),
              FormTextField(
                label: AppStrings.lastName,
                controller: lastNameController,
                validator:
                    (v) =>
                        v == null || v.isEmpty
                            ? AppStrings.enterLastName
                            : null,
              ),
              SizedBox(height: 20.h),
              FormTextField(
                label: AppStrings.email,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) return AppStrings.enterEmail;
                  if (!v.contains('@')) return AppStrings.invalidEmail;
                  return null;
                },
              ),
              SizedBox(height: 20.h),
              FormTextField(
                label: AppStrings.phone,
                controller: phoneController,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.isEmpty) return AppStrings.enterPhone;
                  if (!RegExp(r'^05\d{8}$').hasMatch(v)) {
                    return AppStrings.invalidSaudiPhone;
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.h),
              FormTextField(
                label: AppStrings.whatsapp,
                controller: whatsappController,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.isEmpty) return AppStrings.enterWhatsapp;
                  if (!RegExp(r'^05\d{8}$').hasMatch(v)) {
                    return AppStrings.invalidSaudiPhone;
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.h),
              FormTextField(
                label: AppStrings.address,
                controller: addressController,
                validator:
                    (v) =>
                        v == null || v.isEmpty ? AppStrings.enterAddress : null,
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: FormTextField(
                      label: AppStrings.country,
                      controller: countryController,
                      validator:
                          (v) =>
                              v == null || v.isEmpty
                                  ? AppStrings.enterCountry
                                  : null,
                    ),
                  ),
                  SizedBox(width: 25.w),
                  Expanded(
                    child: FormTextField(
                      label: AppStrings.city,
                      controller: cityController,
                      validator:
                          (v) =>
                              v == null || v.isEmpty
                                  ? AppStrings.enterCity
                                  : null,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: FormTextField(
                      label: AppStrings.street,
                      controller: streetController,
                      validator:
                          (v) =>
                              v == null || v.isEmpty
                                  ? AppStrings.enterStreet
                                  : null,
                    ),
                  ),
                  SizedBox(width: 25.w),
                  Expanded(
                    child: FormTextField(
                      label: AppStrings.building,
                      controller: buildingController,
                      keyboardType: TextInputType.number,
                      validator:
                          (v) =>
                              v == null || v.isEmpty
                                  ? AppStrings.enterBuilding
                                  : null,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: FormTextField(
                      label: AppStrings.apartment,
                      controller: apartmentController,
                      keyboardType: TextInputType.number,
                      validator:
                          (v) =>
                              v == null || v.isEmpty
                                  ? AppStrings.enterApartment
                                  : null,
                    ),
                  ),
                  SizedBox(width: 25.w),
                  Expanded(
                    child: FormTextField(
                      label: AppStrings.floor,
                      controller: floorController,
                      keyboardType: TextInputType.number,
                      validator:
                          (v) =>
                              v == null || v.isEmpty
                                  ? AppStrings.enterFloor
                                  : null,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 35.h),
              CustomButton(
                title: AppStrings.continueToPay,
                height: 45.h,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    final user = UserModel(
                      firstName: firstNameController.text,
                      lastName: lastNameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      whatsapp: whatsappController.text,
                      address: addressController.text,
                      country: countryController.text,
                      city: cityController.text,
                      street: streetController.text,
                      building: buildingController.text,
                      apartment: apartmentController.text,
                      floor: floorController.text,
                    );

                    context.read<UserCubit>().saveUser(user);

                    final cartItems =
                        (context.read<CartCubit>().state as CartLoaded).items
                            .cast<CartItemModel>();
                    context.read<OrderCubit>().createOrder(user, cartItems);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    whatsappController.dispose();
    addressController.dispose();
    countryController.dispose();
    cityController.dispose();
    streetController.dispose();
    buildingController.dispose();
    apartmentController.dispose();
    floorController.dispose();
    super.dispose();
  }
}

import 'package:WinWin/Modules/main/presentation/cubit/saved/saved_cubit.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
import 'package:WinWin/core/shared/widgets/components/main_appbar.dart';
import 'package:WinWin/core/shared/widgets/components/product_item.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  void initState() {
    super.initState();
    // final savedCubit = context.read<SavedCubit>();
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    // if (savedCubit.savedProducts.isEmpty) {
    // await savedCubit.getCachedProducts(context);
    // }
    // });
    // savedCubit.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(
        leftwidget: Container(),
        centerwidget: const Text('Saved', style: AppTextStyles.headlineLarge),
      ),
      body: Padding(
        padding: AppConsts.pagepadding,
        child: Column(
          spacing: 10,
          children: [
            const SizedBox(height: 10),
            // MainTextField(hintText: 'Search', suffixIcon: Icon(Icons.search)),
            Expanded(
              child: BlocBuilder<SavedCubit, SavedState>(
                builder: (context, state) {
                  final savidCubit = context.watch<SavedCubit>();
                  //* no saved products
                  if (savidCubit.savedProducts.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 10),
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: AppColors.second.withAlpha(100),
                            child: const Icon(Icons.error_outline, size: 35),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'No Saved !',
                            style: AppTextStyles.bodyMedium,
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    );
                  }
                  return GridView.builder(
                    itemCount: savidCubit.savedProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.535,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemBuilder: (context, index) => FadeINAnimated(
                      delay_milisec: AppConsts.fadeinDelay + (index * 50),
                      widget: ProductItem(
                        product: savidCubit.savedProducts[index],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

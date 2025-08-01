import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'favorite_button_cubit.dart';
import 'favorite_button_state.dart';

class FavoriteButton extends StatelessWidget {
  final String id;
  final String title;
  final String imageUrl;

  const FavoriteButton({
    super.key,
    required this.id,
    required this.title,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoriteButtonCubit(
        id: id,
        title: title,
        imageUrl: imageUrl,
      ),
      child: const _FavoriteButtonView(),
    );
  }
}

class _FavoriteButtonView extends StatelessWidget {
  const _FavoriteButtonView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteButtonCubit, FavoriteButtonState>(
      builder: (context, state) {
        return IconButton(
          iconSize: state.isFavorite ? 43 : 36,
          icon: Icon(
            Icons.star,
            color: state.isFavorite ? Colors.red : Colors.black,
          ),
          onPressed: () => context.read<FavoriteButtonCubit>().toggleFavorite(),
          splashRadius: 28,
          padding: const EdgeInsets.all(4),
          constraints: const BoxConstraints(),
          style: ButtonStyle(
            overlayColor: WidgetStateProperty.all(Colors.red.withOpacity(0.2)),
          ),
          visualDensity: VisualDensity.compact,
        );
      },
    );
  }
}
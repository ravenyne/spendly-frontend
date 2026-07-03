import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingStateWidget extends StatelessWidget {
  final bool isList;
  final int listCount;

  const LoadingStateWidget({
    super.key,
    this.isList = false,
    this.listCount = 5,
  });

  @override
  Widget build(BuildContext context) {
    if (isList) {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: listCount,
        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey.withAlpha(60),
            highlightColor: Colors.grey.withAlpha(30),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              height: 90,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          );
        },
      );
    }

    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}

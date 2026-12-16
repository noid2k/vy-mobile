import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vy_mobile/features/designers/presentation/bloc/designers_cubit.dart';

class DesignersPage extends StatelessWidget {
  const DesignersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DESIGNERS',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
      ),
      body: BlocBuilder<DesignersCubit, DesignersState>(
        builder: (context, state) {
          if (state is DesignersLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is DesignersError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<DesignersCubit>().loadDesigners(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          if (state is DesignersLoaded) {
            if (state.designers.isEmpty) {
              return const Center(child: Text('No designers yet'));
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.designers.length,
              itemBuilder: (context, index) {
                final designer = state.designers[index];
                final imageUrl =
                    designer.files.isNotEmpty ? designer.files.first.url : null;
                return GestureDetector(
                  onTap: () => context.push('/designer/${designer.id}'),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.grey[200],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (imageUrl != null)
                          CachedNetworkImage(
                            imageUrl: imageUrl,
                            fit: BoxFit.cover,
                          ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.7),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 16,
                          left: 16,
                          right: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                designer.name.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              if (designer.originCountry != null)
                                Text(
                                  designer.originCountry!,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.8),
                                    fontSize: 13,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

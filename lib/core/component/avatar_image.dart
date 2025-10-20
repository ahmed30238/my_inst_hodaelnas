import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AvatarImage extends StatelessWidget {
  final String? imageUrl;
  final File? imageFile;
  final String? name; // اسم المستخدم
  final double? width;
  final double? height;
  final double? radius;
  final BoxShape shape;
  final double borderWidth;
  final Color borderColor;
  final Widget? child;
  final String fallbackAssetPath;
  final BoxFit fit;
  final Color initialBackgroundColor; // لون خلفية الحرف
  final Color initialTextColor; // لون الحرف

  const AvatarImage({
    super.key,
    this.imageUrl,
    this.imageFile,
    this.name,
    this.width,
    this.height,
    this.radius,
    this.shape = BoxShape.rectangle,
    this.borderWidth = 0,
    this.borderColor = Colors.transparent,
    this.child,
    this.fit = BoxFit.cover,
    this.fallbackAssetPath = MyImages.persona,
    this.initialBackgroundColor = const Color(0xFFCCCCCC),
    this.initialTextColor = Colors.white,
  });

  bool _isSvgImage(String path) {
    return path.toLowerCase().endsWith('.svg') || path.contains('.svg');
  }

  bool _isFilePath(String path) {
    return path.startsWith('/') ||
        path.contains('\\') ||
        path.startsWith('file://') ||
        (Platform.isWindows && path.contains(':'));
  }

  String _getInitial() {
    if (name == null || name!.trim().isEmpty) return '';
    return name!.trim()[0].toUpperCase();
  }

  Widget _buildInitialWidget() {
    final initial = _getInitial();
    if (initial.isEmpty) return _buildFallbackImage();

    return Container(
      color: initialBackgroundColor,
      child: Center(
        child: Text(
          initial,
          style: TextStyle(
            color: initialTextColor,
            fontSize: (width ?? 48.w) * 0.4, // حجم الخط 40% من عرض الصورة
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    // إعطاء الأولوية للملف المحلي إذا كان متاحاً
    if (imageFile != null) {
      if (_isSvgImage(imageFile!.path)) {
        return SvgPicture.file(
          imageFile!,
          fit: fit,
        );
      } else {
        return Image.file(
          imageFile!,
          fit: fit,
          errorBuilder: (context, error, stackTrace) => _buildInitialWidget(),
        );
      }
    }

    // لو مفيش صورة ولا ملف، اعرض الحرف الأول
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _buildInitialWidget();
    }

    final url = imageUrl!;

    // Check if it's an asset path
    if (url.startsWith('assets/') || url.startsWith('asset/')) {
      if (_isSvgImage(url)) {
        return SvgPicture.asset(
          url,
          fit: fit,
        );
      } else {
        return Image.asset(
          url,
          fit: fit,
          errorBuilder: (context, error, stackTrace) => _buildInitialWidget(),
        );
      }
    }

    // Check if it's a local file path
    if (_isFilePath(url)) {
      final file = File(url);
      if (_isSvgImage(url)) {
        return SvgPicture.file(
          file,
          fit: fit,
        );
      } else {
        return Image.file(
          file,
          fit: fit,
          errorBuilder: (context, error, stackTrace) => _buildInitialWidget(),
        );
      }
    }

    // Handle network images
    if (_isSvgImage(url)) {
      return SvgPicture.network(
        url,
        fit: fit,
        placeholderBuilder: (context) =>
        const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    } else {
      return CachedNetworkImage(
        imageUrl: url,
        fit: fit,
        placeholder: (context, url) =>
        const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        errorWidget: (context, url, error) => _buildInitialWidget(),
      );
    }
  }

  Widget _buildFallbackImage() {
    if (_isSvgImage(fallbackAssetPath)) {
      return SvgPicture.asset(
        fallbackAssetPath,
        fit: fit,
      );
    } else {
      return Image.asset(
        fallbackAssetPath,
        fit: fit,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.zero,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      width: width ?? 48.w,
      height: height ?? 48.w,
      decoration: BoxDecoration(
        shape: shape,
        border: Border.all(
          width: borderWidth,
          color: borderColor,
        ),
        borderRadius: shape == BoxShape.rectangle ? 8.cr : null,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildImage(),
          if (child != null) child!,
        ],
      ),
    );
  }
}
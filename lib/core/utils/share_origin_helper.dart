import 'package:material_ui/material_ui.dart';

class ShareOriginHelper {
  ShareOriginHelper._();

  static Rect getOriginFromContext(BuildContext context) {
    final renderObject = context.findRenderObject();
    if (renderObject is RenderBox && renderObject.hasSize) {
      final offset = renderObject.localToGlobal(Offset.zero);
      if (renderObject.size.width > 0 && renderObject.size.height > 0) {
        return offset & renderObject.size;
      }
    }

    final screenSize = MediaQuery.sizeOf(context);
    return Rect.fromCenter(
      center: Offset(screenSize.width / 2, screenSize.height / 2),
      width: 1,
      height: 1,
    );
  }
}

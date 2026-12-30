import 'package:material_ui/material_ui.dart';

import '../models/StudentModel.dart';

class StudentItemComponent extends StatelessWidget {
  final StudentModel student;
  final VoidCallback? onTap;

  const StudentItemComponent({
    super.key,
    required this.student,
    this.onTap,
  });

  ImageProvider? _resolveImageProvider() {
    final String path = student.image.trim();
    if (path.isEmpty) {
      return null;
    }
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  String _formatScore(double score) {
    return score % 1 == 0 ? score.toStringAsFixed(0) : score.toString();
  }

  @override
  Widget build(BuildContext context) {
    final ImageProvider? imageProvider = _resolveImageProvider();
    const TextStyle infoTextStyle = TextStyle(
      fontSize: 14,
      color: Colors.black,
    );

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black, width: 1),
          borderRadius: BorderRadius.circular(15),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double imageSize = constraints.maxWidth.isFinite
                ? (constraints.maxWidth * 0.3).clamp(64.0, 120.0)
                : 90.0;

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: imageSize,
                  height: imageSize,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E8EC),
                    border: Border.all(color: Colors.black, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  foregroundDecoration: imageProvider != null
                      ? BoxDecoration(
                          border: Border.all(color: Colors.black, width: 1),
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.cover,
                            onError: (exception, stackTrace) {},
                          ),
                        )
                      : null,
                  child: Center(
                    child: Icon(
                      Icons.person,
                      size: imageSize * 0.65,
                      color: Colors.blueGrey.shade400,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Họ tên: ${student.name}',
                        style: infoTextStyle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Lớp: ${student.className}',
                        style: infoTextStyle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Điểm: ${_formatScore(student.score)}',
                        style: infoTextStyle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

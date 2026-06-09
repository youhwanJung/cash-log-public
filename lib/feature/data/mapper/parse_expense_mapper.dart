import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/text_block_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/rect_request_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class ParseExpenseMapper {
  static ParseExpenseRequestDto fromRecognizedTexts(
      List<RecognizedText> recognizedTexts,
      ) {
    final List<TextBlockRequestDto> textBlocks = [];

    for (int i = 0; i < recognizedTexts.length; i++) {
      appLog('===== 이미지 ${i + 1} =====');
      for (final block in recognizedTexts[i].blocks) {
        for (final line in block.lines) {
          final rect = line.boundingBox;
          debugPrint('📝 text: ${line.text} | rect: (${rect.left.toInt()}, ${rect.top.toInt()}, ${rect.right.toInt()}, ${rect.bottom.toInt()})');
          textBlocks.add(
            TextBlockRequestDto(
              text: line.text,
              rect: RectRequestDto(
                left: rect.left,
                top: rect.top,
                right: rect.right,
                bottom: rect.bottom,
              ),
            ),
          );
        }
      }
    }
    appLog('===========================================================================');

    return ParseExpenseRequestDto(
      textBlocks: textBlocks,
    );
  }
}
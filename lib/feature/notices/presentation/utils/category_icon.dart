import 'package:flutter/material.dart';
import 'package:ten_ms_assessment/feature/notices/domain/model/notice.dart';

IconData categoryIcon(NoticeCategory category) => switch (category) {
      NoticeCategory.exams => Icons.school_outlined,
      NoticeCategory.classes => Icons.article_outlined,
      NoticeCategory.general => Icons.campaign_outlined,
    };

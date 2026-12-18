import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/otp_field_accessibility.dart';
import 'tabs/otp_field_code.dart';
import 'tabs/otp_field_overview.dart';
import 'tabs/otp_field_storybook.dart';
import 'tabs/otp_field_variants.dart';

/// Metadados canônicos de documentação do componente `TrOtpField`.
const otpFieldInfo = ComponentDocumentationInfo(
  title: 'TrOtpField',
  description:
      'Campo segmentado de senha de uso único (OTP) com length configurável, '
      'filtragem numérica padrão, distribuição automática ao colar, navegação '
      'por teclado (backspace e setas) e callback onCompleted.',
  componentPath: 'lib/src/components/otp_field/tr_otp_field.dart',
  routePath: 'components/form/otp-field',
);

/// Página de documentação do componente `TrOtpField`.
final class OtpFieldPage extends ComponentDocumentationPage<TrOtpField> {
  /// Cria uma [OtpFieldPage].
  const OtpFieldPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => otpFieldInfo;

  @override
  ComponentOverviewTab<TrOtpField> get overview =>
      const OtpFieldOverview(info: otpFieldInfo);

  @override
  ComponentVariantsTab<TrOtpField> get variants =>
      const OtpFieldVariants(info: otpFieldInfo);

  @override
  ComponentCodeTab<TrOtpField> get code =>
      const OtpFieldCode(info: otpFieldInfo);

  @override
  ComponentAccessibilityTab<TrOtpField> get accessibility =>
      const OtpFieldAccessibility(info: otpFieldInfo);

  @override
  ComponentStorybookTab<TrOtpField> get storybook =>
      const OtpFieldStorybook(info: otpFieldInfo);
}

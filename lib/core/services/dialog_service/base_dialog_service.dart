/// Blocking success / error dialogs. The implementation (e.g.
/// `AlertDialogService`) is added with the design system.
abstract class BaseDialogService {
  void showSuccessAlert({
    required String message,
    String? title,
    void Function()? onTap,
    String? buttonText,
  });

  void showErrorAlert({
    required String message,
    String? title,
    void Function()? onTap,
    String? buttonText,
  });
}

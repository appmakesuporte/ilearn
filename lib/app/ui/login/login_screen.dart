import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilearn/app/core/themes/app_colors.dart';
import 'package:ilearn/app/core/widgets/text_field_widget.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: Form(
          key: formKey,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo no topo
                    Image.asset(
                      "assets/images/ilearn-logo-branca.png",
                      width: 120,
                    ),

                    const SizedBox(height: 40),

                    Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 28,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Faça seu Login",
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),

                            TextFieldWidget(
                              onTapOutside: (_) => FocusScope.of(context).unfocus(),
                              validator: Validatorless.multiple([
                                Validatorless.required("E-mail é obrigatório"),
                                Validatorless.email("E-mail inválido!"),
                              ]),
                              controller: emailController,
                              label: "E-mail",
                              icon: Icons.email_outlined,
                              textInputType: TextInputType.emailAddress,
                            ),

                            TextFieldWidget(
                              onTapOutside: (_) => FocusScope.of(context).unfocus(),
                              validator: Validatorless.multiple([
                                Validatorless.required("Senha é obrigatório"),
                                Validatorless.min(
                                  6,
                                  'A senha deve ter no mínimo 6 caracteres!',
                                ),
                              ]),
                              controller: passwordController,
                              label: "Senha",
                              icon: Icons.lock_outline,
                              isSecret: true,
                            ),

                            const SizedBox(height: 24),

                            Consumer(
                              builder: (context, ref, child) {
                                final state = ref.watch(loginViewModelProvider);
                                return ButtonWidget(
                                  isLoading: state.isLoading,
                                  child: Text(
                                    "Entrar",
                                    style: AppTextStyle.button,
                                  ),
                                  onPressed: () {
                                    switch (formKey.currentState?.validate()) {
                                      case (false || null):
                                        break;
                                      case true:
                                        final viewmodel = ref.read(
                                          loginViewModelProvider.notifier,
                                        );
                                        viewmodel.signIn(
                                          emailController.text,
                                          passwordController.text,
                                        );
                                    }
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

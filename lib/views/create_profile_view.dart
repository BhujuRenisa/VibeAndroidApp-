import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';
import 'package:vibe/views/dashboard_view.dart';
import 'package:vibe/widgets/textfield_widget.dart';

class CreateProfileView extends StatefulWidget {
  const CreateProfileView({super.key});

  @override
  State<CreateProfileView> createState() => _CreateProfileViewState();
}

class _CreateProfileViewState extends State<CreateProfileView> {
  final _formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final bioController = TextEditingController();

  final List<String> lookingForOptions = [
    'Dating',
    'Friendship',
    'Casual Hangouts',
  ];

  final List<String> selectedOptions = [];

  void toggleOption(String option, bool selected) {
    setState(() {
      if (selected) {
        selectedOptions.add(option);
      } else {
        selectedOptions.remove(option);
      }
    });
  }

  void continueProfile() {
    if (_formKey.currentState!.validate()) {
      if (selectedOptions.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select what you are looking for'),
          ),
        );
        return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardView(),
        ),
      );
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsCore.background,

      appBar: AppBar(
        title: const Text('Create Profile'),
        centerTitle: true,
        backgroundColor: AppColorsCore.background,
        foregroundColor: AppColorsCore.textDark,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Let people get to know you!',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColorsCore.textGrey,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // Profile Picture
                Center(
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 55,
                        backgroundColor: AppColorsCore.field,
                        child: Icon(
                          Icons.person_outline,
                          size: 55,
                          color: AppColorsCore.textGrey,
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Profile photo upload will be added later',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.camera_alt_outlined,
                          color: AppColorsCore.accent,
                        ),
                        label: const Text(
                          'Add Profile Photo',
                          style: TextStyle(
                            color: AppColorsCore.accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Username
                const Text(
                  'Username',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColorsCore.textDark,
                  ),
                ),

                const SizedBox(height: 10),

                TextfieldWidget(
                  hintText: 'Enter your username',
                  prefixIcon: Icons.person_outline,
                  controller: usernameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a username';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Bio
                const Text(
                  'About Me',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColorsCore.textDark,
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: bioController,
                  maxLines: 4,
                  maxLength: 150,
                  decoration: InputDecoration(
                    hintText: 'Tell people a little about yourself...',
                    hintStyle: const TextStyle(
                      color: AppColorsCore.textGrey,
                    ),
                    filled: true,
                    fillColor: AppColorsCore.field,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please write a short bio';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Looking For
                const Text(
                  'What are you looking for?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColorsCore.textDark,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'You can select more than one option.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColorsCore.textGrey,
                  ),
                ),

                const SizedBox(height: 12),

                // Multiple Selection
                ...lookingForOptions.map((option) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: AppColorsCore.field,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: CheckboxListTile(
                      title: Text(
                        option,
                        style: const TextStyle(
                          color: AppColorsCore.textDark,
                        ),
                      ),
                      value: selectedOptions.contains(option),
                      activeColor: AppColorsCore.accent,
                      onChanged: (value) {
                        toggleOption(option, value ?? false);
                      },
                    ),
                  );
                }),

                const SizedBox(height: 25),

                // Continue Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: continueProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColorsCore.button,
                      foregroundColor: AppColorsCore.textDark,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text('Continue'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

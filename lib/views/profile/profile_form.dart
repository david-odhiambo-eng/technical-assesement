import 'package:flutter/material.dart';
import 'package:tectnical_assessment/services/profile_service.dart';

class ProfileForm extends StatefulWidget {
  final ProfileService profileService;

  const ProfileForm({super.key, required this.profileService});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    
    // Initialize controllers with current values
    _fullNameController = TextEditingController(text: widget.profileService.formData.fullName);
    _emailController = TextEditingController(text: widget.profileService.formData.email);
    _passwordController = TextEditingController(text: widget.profileService.formData.password);
    _confirmPasswordController = TextEditingController(text: widget.profileService.formData.confirmPassword);
    
    // Add listeners to update the service when text changes
    _fullNameController.addListener(() {
      widget.profileService.updateFullName(_fullNameController.text);
    });
    
    _emailController.addListener(() {
      widget.profileService.updateEmail(_emailController.text);
    });
    
    _passwordController.addListener(() {
      widget.profileService.updatePassword(_passwordController.text);
    });
    
    _confirmPasswordController.addListener(() {
      widget.profileService.updateConfirmPassword(_confirmPasswordController.text);
    });
  }

  @override
  void didUpdateWidget(ProfileForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Update controllers when form is reset after successful submission
    if (widget.profileService.formData.fullName != _fullNameController.text) {
      _fullNameController.text = widget.profileService.formData.fullName;
    }
    if (widget.profileService.formData.email != _emailController.text) {
      _emailController.text = widget.profileService.formData.email;
    }
    if (widget.profileService.formData.password != _passwordController.text) {
      _passwordController.text = widget.profileService.formData.password;
    }
    if (widget.profileService.formData.confirmPassword != _confirmPasswordController.text) {
      _confirmPasswordController.text = widget.profileService.formData.confirmPassword;
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Success Message
        if (widget.profileService.successMessage.isNotEmpty)
          _buildSuccessMessage(),

        // Error Message
        if (widget.profileService.error.isNotEmpty)
          _buildErrorMessage(),

        const SizedBox(height: 20),

        // Full Name Field
        _buildTextField(
          label: 'Full Name',
          hintText: 'Enter your full name',
          icon: Icons.person,
          controller: _fullNameController,
          errorText: widget.profileService.validationErrors['fullName'],
        ),

        const SizedBox(height: 16),

        // Email Field
        _buildTextField(
          label: 'Email Address',
          hintText: 'Enter your email',
          icon: Icons.email,
          keyboardType: TextInputType.emailAddress,
          controller: _emailController,
          errorText: widget.profileService.validationErrors['email'],
        ),

        const SizedBox(height: 16),

        // Favorite Category Dropdown
        _buildDropdownField(),

        const SizedBox(height: 16),

        // Password Field
        _buildTextField(
          label: 'Password',
          hintText: 'Enter your password',
          icon: Icons.lock,
          obscureText: true,
          controller: _passwordController,
          errorText: widget.profileService.validationErrors['password'],
        ),

        const SizedBox(height: 16),

        // Confirm Password Field
        _buildTextField(
          label: 'Confirm Password',
          hintText: 'Confirm your password',
          icon: Icons.lock_outline,
          obscureText: true,
          controller: _confirmPasswordController,
          errorText: widget.profileService.validationErrors['confirmPassword'],
        ),

        const SizedBox(height: 32),

        // Submit Button
        _buildSubmitButton(),

        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSuccessMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.green[700]),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              widget.profileService.successMessage,
              style: TextStyle(color: Colors.green[700]),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: widget.profileService.clearMessages,
            iconSize: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: Colors.red[700]),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              widget.profileService.error,
              style: TextStyle(color: Colors.red[700]),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: widget.profileService.clearMessages,
            iconSize: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hintText,
    required IconData icon,
    required TextEditingController controller,
    String? errorText,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            errorText: errorText,
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField() {
    const categories = [
      'Nature',
      'Technology',
      'Animals',
      'Travel',
      'Food',
      'Sports',
      'Art',
      'Music'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Favorite Category',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: widget.profileService.formData.favoriteCategory,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            prefixIcon: const Icon(Icons.category),
          ),
          items: categories.map((String category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(category),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              widget.profileService.updateFavoriteCategory(newValue);
            }
          },
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return ElevatedButton(
      onPressed: widget.profileService.isLoading ? null : () => widget.profileService.submitForm(),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE1BEE7),
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 4,
      ),
      child: widget.profileService.isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Text(
              'Submit Profile',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
    );
  }
}
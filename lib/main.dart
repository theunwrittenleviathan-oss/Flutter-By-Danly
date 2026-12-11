// Danly Dela Cruz, danlydelacruz@gmail.com
// ACT04: Flutter Rows and Columns
// ACT05: Flutter TextField
// ACT06: Flutter Stacks and Forms
// ACT07: Flutter AlertDialog (I made some of them redirect to prev activities cause I used those functions before on them)
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Buttons Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: false,
      ),
      home: const ButtonsExample(),
    );
  }
}

// All the button types required by the activity
enum ButtonType {
  flat('Flat Button', Icons.crop_square, Colors.blue),
  raised('Raised Button', Icons.layers, Colors.green),
  floating('Floating Button', Icons.add_circle, Colors.orange),
  dropdown('Drop Down Button', Icons.arrow_drop_down_circle, Colors.purple),
  iconButton('Icon Button', Icons.favorite, Colors.red),
  inkwell('InkWell Button', Icons.touch_app, Colors.teal),
  popup('Pop-up Menu Button', Icons.more_vert, Colors.indigo),
  outline('Outline Button', Icons.check_box_outline_blank, Colors.deepOrange);

  const ButtonType(this.label, this.icon, this.color);
  final String label;
  final IconData icon;
  final MaterialColor color;
}

class ButtonsExample extends StatefulWidget {
  const ButtonsExample({super.key});

  @override
  State<ButtonsExample> createState() => _ButtonsExampleState();
}

class _ButtonsExampleState extends State<ButtonsExample> {
  static const _bold = TextStyle(fontSize: 18, fontWeight: FontWeight.bold);
  static const _menu = {
    'Edit': Icons.edit,
    'Share': Icons.share,
    'Delete': Icons.delete,
  };

  ButtonType? selected; // which button type is currently shown
  String dropdownValue = 'I';
  int counter = 0;

  void _pressed() => setState(() => counter++);

  // Builds the button that matches the selected text
  Widget _buildButton(ButtonType type) {
    final c = type.color;
    const pad = EdgeInsets.symmetric(horizontal: 28, vertical: 14);

    switch (type) {
      // Flat Button (FlatButton is now called TextButton)
      case ButtonType.flat:
        return TextButton(
          style: TextButton.styleFrom(foregroundColor: c, textStyle: _bold),
          onPressed: _pressed,
          child: const Text('Flat Button'),
        );

      // Raised Button (RaisedButton is now called ElevatedButton)
      case ButtonType.raised:
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: c,
            foregroundColor: Colors.white,
            elevation: 12,
            padding: pad,
            textStyle: _bold,
          ),
          onPressed: _pressed,
          child: const Text('Raised Button'),
        );

      // Floating Button: the real one is at the bottom-right of the Scaffold
      case ButtonType.floating:
        return const SizedBox.shrink();

      // Drop Down Button
      case ButtonType.dropdown:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: c.shade50,
            border: Border.all(color: c, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: dropdownValue,
            underline: const SizedBox(),
            icon: Icon(Icons.arrow_drop_down_circle, color: c),
            style: _bold.copyWith(color: c),
            items: ['I', 'am', 'Dan']
                .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                .toList(),
            onChanged: (v) => setState(() {
              dropdownValue = v!;
              counter++;
            }),
          ),
        );

      // Icon Button (skull emoji)
      case ButtonType.iconButton:
        return IconButton(
          icon: const Text('💀', style: TextStyle(fontSize: 40)),
          iconSize: 48,
          splashRadius: 32,
          tooltip: 'Skull',
          onPressed: _pressed,
        );

      // InkWell Button (custom design + ripple effect)
      case ButtonType.inkwell:
        return Material(
          color: c,
          borderRadius: BorderRadius.circular(30),
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            splashColor: Colors.white54,
            highlightColor: Colors.white24,
            onTap: _pressed,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.touch_app, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'InkWell Button',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );

      // Pop-up Menu Button
      case ButtonType.popup:
        return PopupMenuButton<String>(
          icon: Icon(Icons.more_vert, size: 40, color: c),
          tooltip: 'Show menu',
          onSelected: (_) => _pressed(),
          itemBuilder: (context) => _menu.entries
              .map((e) => PopupMenuItem(
                    value: e.key,
                    child: Row(
                      children: [
                        Icon(e.value, size: 20),
                        const SizedBox(width: 12),
                        Text(e.key),
                      ],
                    ),
                  ))
              .toList(),
        );

      // Outline Button (OutlineButton is now called OutlinedButton)
      case ButtonType.outline:
        return OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: c,
            side: BorderSide(color: c, width: 3),
            padding: pad,
            textStyle: _bold,
          ),
          onPressed: _pressed,
          child: const Text('Outline Button'),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final type = selected;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flutter Buttons Example',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      // Side navigation menu: tap a text to show its button
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ), //This is also my credentials for authorship
              accountName: Text('Danly Dela Cruz'),
              accountEmail: Text('danlydelacruz@gmail.com'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.yellow,
                child: Text(
                  'DDC',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            for (final t in ButtonType.values)
              ListTile(
                leading: Icon(t.icon, color: t.color),
                title: Text(t.label),
                selected: selected == t,
                selectedColor: t.color,
                selectedTileColor: t.color.shade50,
                onTap: () {
                  setState(() => selected = t);
                  Navigator.pop(context);
                },
              ),

            // Activity 4
            const Divider(),
            ListTile(
              leading: const Icon(Icons.view_week, color: Colors.blue),
              title: const Text('ACT04: Rows and Columns'),
              onTap: () {
                Navigator.pop(context); // close the drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RowsColumnsPage()),
                );
              },
            ),

            // Activity 5, same idea as the one above
            ListTile(
              leading: const Icon(Icons.text_fields, color: Colors.blue),
              title: const Text('ACT05: TextField'),
              onTap: () {
                Navigator.pop(context); // close the drawer first
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TextFieldPage()),
                );
              },
            ),

            // Activity 6, same idea as the one above
            ListTile(
              leading: const Icon(Icons.account_box, color: Colors.blue),
              title: const Text('ACT06: Stacks and Forms'),
              onTap: () {
                Navigator.pop(context); // close the drawer first
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileFormPage()),
                );
              },
            ),

            // Activity 7, same idea as the one above
            ListTile(
              leading: const Icon(Icons.warning_amber, color: Colors.blue),
              title: const Text('ACT07: Alert Dialog'),
              onTap: () {
                Navigator.pop(context); // close the drawer first
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AlertDialogPage()),
                );
              },
            ),
          ],
        ),
      ),

      // Main screen content
      body: Center(
        child: type == null
            ? const Text(
                'Open the menu and tap a button name.',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildButton(type),
                  const SizedBox(height: 32),
                  Text(
                    'Button pressed ($counter total)',
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
      ),

      // Floating Button: only visible when "Floating Button" is selected
      floatingActionButton: type == ButtonType.floating
          ? FloatingActionButton(
              onPressed: _pressed,
              backgroundColor: ButtonType.floating.color,
              foregroundColor: Colors.white,
              tooltip: 'Floating Button',
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}

// Activity 4 Flutter Rows and Columns
class RowsColumnsPage extends StatelessWidget {
  const RowsColumnsPage({super.key});

  static const _languages = ['React.js', 'Flutter', 'Spanish'];

  //  button style for both examples (It just changes color)
  Widget _languageButton(String label, Color background, Color textColor) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: background,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      onPressed: () {},
      child: Text(label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'ACT04: Flutter Rows and Columns',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.vertical_distribute), text: 'Column Example'),
              Tab(icon: Icon(Icons.horizontal_distribute), text: 'Row Example'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // COLUMN: 
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (final name in _languages)
                      _languageButton(name, Colors.red, Colors.amber),
                  ],
                ),
              ),
            ),

            // ROW:
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (final name in _languages)
                      _languageButton(name, Colors.green, Colors.yellow),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Activity 5 Flutter TextField
// Stateful because the controllers need to live as long as the screen does
class TextFieldPage extends StatefulWidget {
  const TextFieldPage({super.key});

  @override
  State<TextFieldPage> createState() => _TextFieldPageState();
}

class _TextFieldPageState extends State<TextFieldPage> {
  // these two keep whatever the user types in each field
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // dispose the controllers when the page closes so they don't stay in memory
  @override
  void dispose() {
    nameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // pop-up that shows the typed user name (like the 2nd screenshot)
  // ACT07: this is also the Basic AlertDialog (Title + Message + OK button)
  void _showAlert() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Alert Message'),
        content: Text(nameController.text),
        actions: [
          // OK only closes the dialog
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flutter TextField Example',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // scroll view para yung keyboard doesn't cover the fields on small phones
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              // User Name field
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'User Name',
                  hintText: 'Enter Your Name',
                ),
              ),
              const SizedBox(height: 20),

              // Password field, obscureText hides the characters
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                  hintText: 'Enter Password',
                ),
              ),
              const SizedBox(height: 10),

              // Sign In button (RaisedButton is ElevatedButton now)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: _showAlert,
                child: const Text('Sign In'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Activity 6 Flutter Stacks and Forms
class ProfileFormPage extends StatefulWidget {
  const ProfileFormPage({super.key});

  @override
  State<ProfileFormPage> createState() => _ProfileFormPageState();
}

class _ProfileFormPageState extends State<ProfileFormPage> {
  // the actual Form needs this key cause we need to call validate() on it
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // one controller for each field
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController moneyController = TextEditingController();
  final TextEditingController jobController = TextEditingController();

  // dispose the controllers when the page closes
  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    moneyController.dispose();
    jobController.dispose();
    super.dispose();
  }

  // This gives back an error message if theres nothing
  String? _required(String? value, String message) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  // the dialog only shows when every field passes
  // ACT07 Part 3: Submit validates the form, then shows the AlertDialog only if it's valid
  void _submit() {
    if (_formKey.currentState!.validate()) {
      _showAlert();
    }
  }

  // It pops up after you submit it
  // ACT07: Basic AlertDialog opened with showDialog (Title + Message + OK button)
  void _showAlert() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Registration Successful'),
        content: Text(
          'Name: ${firstNameController.text.trim()} ${lastNameController.text.trim()}\n'
          'Email: ${emailController.text.trim()}',
        ),
        actions: [
          // OK only closes the dialog
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  // profile header made with a Stack
  Widget _buildHeader() {
    return SizedBox(
      width: double.infinity,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // background color I did for the header
          Positioned.fill(child: Container(color: Colors.indigo)),

          // avatar in the center
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.yellow,
            child: Icon(Icons.person, size: 60, color: Colors.indigo),
          ),

          // name at the bottom
          const Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Text(
              'Danly Dela Cruz',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ACT06: Stacks and Forms',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // scroll view so the keyboard doesn't cover the fields on small phones
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),

            // the form is under the header
            Padding(
              padding: const EdgeInsets.all(15),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // First Name
                    TextFormField(
                      controller: firstNameController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'First Name',
                        hintText: 'Enter Your First Name',
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (v) => _required(v, 'Please enter your first name'),
                    ),
                    const SizedBox(height: 15),

                    // Last Name
                    TextFormField(
                      controller: lastNameController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Last Name',
                        hintText: 'Enter Your Last Name',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: (v) => _required(v, 'Please enter your last name'),
                    ),
                    const SizedBox(height: 15),

                    // Email, I also made it so that it checks @
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Email Address',
                        hintText: 'Enter Your Email',
                        prefixIcon: Icon(Icons.email),
                      ),
                      validator: (v) {
                        final empty = _required(v, 'Please enter your email');
                        if (empty != null) return empty;
                        if (!v!.contains('@')) return 'Email needs an @';
                        return null;
                      },
                    ),
                    const SizedBox(height: 15),

                    // Money?
                    TextFormField(
                      controller: moneyController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Money?',
                        hintText: 'Type your answer',
                        prefixIcon: Icon(Icons.attach_money),
                      ),
                      validator: (v) => _required(v, 'Please answer this one'),
                    ),
                    const SizedBox(height: 15),

                    // laziest high paying job
                    TextFormField(
                      controller: jobController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "What's the laziest high paying job?",
                        hintText: 'Type your answer',
                        prefixIcon: Icon(Icons.work),
                      ),
                      validator: (v) => _required(v, 'Please answer this one'),
                    ),
                    const SizedBox(height: 20),

                    // Submit button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: _submit,
                        child: const Text('Submit'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Activity 7 Flutter AlertDialog
// The Basic AlertDialog (ACT05 Sign In) and the Submit + validate AlertDialog
// (ACT06 form) are already built, so those two buttons just open those pages.
// The Confirmation, Select and TextField AlertDialogs are new and live here.
class AlertDialogPage extends StatefulWidget {
  const AlertDialogPage({super.key});

  @override
  State<AlertDialogPage> createState() => _AlertDialogPageState();
}

class _AlertDialogPageState extends State<AlertDialogPage> {
  static const _languages = ['React.js', 'Flutter', 'Spanish'];

  // used by the TextField AlertDialog, kept here so it isn't disposed
  // while the dialog is still closing
  final TextEditingController dialogController = TextEditingController();

  // shows what the user did in the last dialog
  String result = 'Your dialog choices will show up here.';

  @override
  void dispose() {
    dialogController.dispose();
    super.dispose();
  }

  // this opens one of the earlier pages that already has its AlertDialog
  void _open(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  // Confirmation AlertDialog: Cancel / Confirm
  Future<void> _showConfirmDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm'),
        content: const Text('Are you sure you want to continue?'),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: const Text('Confirm'),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    if (!mounted) return; // the page may be closed while the dialog was open
    setState(() {
      // tapping outside the dialog gives null, so it counts as cancelled
      result = confirmed == true
          ? 'Confirmation: you pressed Confirm'
          : 'Confirmation: cancelled';
    });
  }

  // Select AlertDialog: you can pick on the options here like spanish or another option
  Future<void> _showSelectDialog() async {
    final picked = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select a Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final lang in _languages)
              ListTile(
                title: Text(lang),
                onTap: () => Navigator.of(context).pop(lang),
              ),
          ],
        ),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (picked != null) {
      setState(() => result = 'Selected: $picked');
    }
  }

  // TextField AlertDialog: this can type something inside the dialog
  Future<void> _showTextFieldDialog() async {
    dialogController.clear();
    final text = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Enter Your Nickname'),
        content: TextField(
          controller: dialogController,
          autofocus: true,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Type here',
          ),
        ),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          TextButton(
            child: const Text('OK'),
            onPressed: () =>
                Navigator.of(context).pop(dialogController.text.trim()),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (text != null && text.isNotEmpty) {
      setState(() => result = 'You typed: $text');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ACT07: Alert Dialog',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // scroll view so small phones can still reach every button
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // already built in the earlier activities
              const Text(
                'Already built (opens the earlier page)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'Tap Sign In or Submit on that page to see the dialog.',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => _open(const TextFieldPage()),
                child: const Text('Basic AlertDialog (ACT05)'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => _open(const ProfileFormPage()),
                child: const Text('Submit + Validate AlertDialog (ACT06)'),
              ),

              const Divider(height: 40),

              // new in ACT07
              const Text(
                'New in ACT07',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: _showConfirmDialog,
                child: const Text('Confirmation AlertDialog'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: _showSelectDialog,
                child: const Text('Select AlertDialog'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: _showTextFieldDialog,
                child: const Text('TextField AlertDialog'),
              ),
              const SizedBox(height: 20),

              Text(
                result,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
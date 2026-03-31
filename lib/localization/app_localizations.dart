class AppLocalizations {
  static const String defaultLanguage = 'en';
  
  // All available languages
  static const List<String> supportedLanguages = ['en', 'hi', 'mr'];
  static const Map<String, String> languageNames = {
    'en': 'English',
    'hi': 'हिन्दी',
    'mr': 'मराठी',
  };

  // English Translations
  static const Map<String, String> en = {
    // General
    'app_title': 'KrushiConnect+',
    'tagline': 'Connecting Farmers & Workers',
    'language': 'Language',
    'select_language': 'Select Language',
    'ok': 'OK',
    'cancel': 'Cancel',
    'back': 'Back',
    'logout': 'Logout',
    'settings': 'Settings',

    // Login Screen
    'select_role': 'Select Your Role',
    'farmer': 'Farmer',
    'worker': 'Worker',
    'equipment_owner': 'Equipment Owner',
    'full_name': 'Full Name',
    'phone_number': 'Phone Number',
    'password': 'Password',
    'login': 'Login',
    'sign_up': 'Sign Up',
    'dont_have_account': "Don't have an account?",
    'please_fill_all_fields': 'Please fill all fields',

    // Farmer Dashboard
    'post_job': 'Post Job',
    'my_jobs': 'My Jobs',
    'equipment': 'Equipment',
    'post_a_new_job': 'Post a New Job',
    'select_job_type': 'Select Job Type',
    'plowing': 'Plowing',
    'sowing': 'Sowing',
    'harvesting': 'Harvesting',
    'maintenance': 'Maintenance',
    'job_title': 'Job Title',
    'location': 'Location',
    'wage': 'Wage per Day',
    'description': 'Description',
    'post': 'Post',
    'voice_input': 'Voice Input',
    'posted_on': 'Posted on',
    'active': 'Active',
    'inactive': 'Inactive',
    'no_jobs_posted': 'No jobs posted yet',

    // Worker Dashboard
    'find_jobs': 'Find Jobs',
    'all': 'All',
    'apply_now': 'Apply Now',
    'applied': 'Applied',
    'farmer_name': 'Farmer Name',
    'job_type': 'Job Type',
    'no_jobs_available': 'No jobs available',
    'view_equipment': 'View Equipment',

    // Equipment Screen
    'equipment_rental': 'Equipment Rental',
    'rent_equipment': 'Rent Equipment',
    'available': 'Available',
    'unavailable': 'Unavailable',
    'price_per_day': 'Price/Day',
    'request_rental': 'Request Rental',
    'start_date': 'Start Date',
    'end_date': 'End Date',
    'total_price': 'Total Price',
    'confirm_request': 'Confirm Request',
    'rental_requested': 'Rental Requested!',
    'select_dates': 'Please select dates',
    'tractor': 'Tractor',
    'thresher': 'Thresher',
    'plow': 'Plow',
    'harrow': 'Harrow',

    // Equipment Owner Dashboard
    'add_equipment': 'Add Equipment',
    'requests': 'Requests',
    'equipment_type': 'Equipment Type',
    'add_new_equipment': 'Add New Equipment',
    'equipment_name': 'Equipment Name',
    'my_equipment': 'My Equipment',
    'rental_requests': 'Rental Requests',
    'requester_name': 'Requester Name',
    'requester_phone': 'Phone',
    'dates': 'Dates',
    'status': 'Status',
    'accept': 'Accept',
    'reject': 'Reject',
    'pending': 'Pending',
    'approved': 'Approved',
    'rejected': 'Rejected',
    'no_requests': 'No rental requests yet',

    // Validation Messages
    'enter_name': 'Please enter your name',
    'enter_phone': 'Please enter your phone number',
    'enter_password': 'Please enter your password',
  };

  // Hindi Translations
  static const Map<String, String> hi = {
    // General
    'app_title': 'कृषि कनेक्ट+',
    'tagline': 'किसानों और कर्मचारियों को जोड़ना',
    'language': 'भाषा',
    'select_language': 'भाषा चुनें',
    'ok': 'ठीक है',
    'cancel': 'रद्द करें',
    'back': 'वापस',
    'logout': 'लॉगआउट',
    'settings': 'सेटिंग्स',

    // Login Screen
    'select_role': 'अपनी भूमिका चुनें',
    'farmer': 'किसान',
    'worker': 'कर्मचारी',
    'equipment_owner': 'उपकरण मालिक',
    'full_name': 'पूरा नाम',
    'phone_number': 'फोन नंबर',
    'password': 'पासवर्ड',
    'login': 'लॉगिन करें',
    'sign_up': 'साइन अप करें',
    'dont_have_account': 'खाता नहीं है?',
    'please_fill_all_fields': 'कृपया सभी फील्ड भरें',

    // Farmer Dashboard
    'post_job': 'नौकरी पोस्ट करें',
    'my_jobs': 'मेरी नौकरियां',
    'equipment': 'उपकरण',
    'post_a_new_job': 'एक नई नौकरी पोस्ट करें',
    'select_job_type': 'नौकरी का प्रकार चुनें',
    'plowing': 'जुताई',
    'sowing': 'बुवाई',
    'harvesting': 'कटाई',
    'maintenance': 'रखरखाव',
    'job_title': 'काम का शीर्षक',
    'location': 'स्थान',
    'wage': 'दैनिक मजदूरी',
    'description': 'विवरण',
    'post': 'पोस्ट करें',
    'voice_input': 'आवाज इनपुट',
    'posted_on': 'पर पोस्ट किया गया',
    'active': 'सक्रिय',
    'inactive': 'निष्क्रिय',
    'no_jobs_posted': 'अभी कोई नौकरी पोस्ट नहीं की गई',

    // Worker Dashboard
    'find_jobs': 'नौकरियां खोजें',
    'all': 'सभी',
    'apply_now': 'अभी आवेदन करें',
    'applied': 'आवेदन किया गया',
    'farmer_name': 'किसान का नाम',
    'job_type': 'नौकरी प्रकार',
    'no_jobs_available': 'कोई नौकरी उपलब्ध नहीं है',
    'view_equipment': 'उपकरण देखें',

    // Equipment Screen
    'equipment_rental': 'उपकरण किराया',
    'rent_equipment': 'उपकरण किराए पर लें',
    'available': 'उपलब्ध',
    'unavailable': 'अनुपलब्ध',
    'price_per_day': 'कीमत/दिन',
    'request_rental': 'किराये का अनुरोध करें',
    'start_date': 'शुरुआत की तारीख',
    'end_date': 'अंतिम तारीख',
    'total_price': 'कुल कीमत',
    'confirm_request': 'अनुरोध की पुष्टि करें',
    'rental_requested': 'किराये का अनुरोध!',
    'select_dates': 'कृपया तारीखें चुनें',
    'tractor': 'ट्रैक्टर',
    'thresher': 'थ्रेशर',
    'plow': 'हल',
    'harrow': 'हैरो',

    // Equipment Owner Dashboard
    'add_equipment': 'उपकरण जोड़ें',
    'requests': 'अनुरोध',
    'equipment_type': 'उपकरण का प्रकार',
    'add_new_equipment': 'नया उपकरण जोड़ें',
    'equipment_name': 'उपकरण का नाम',
    'my_equipment': 'मेरा उपकरण',
    'rental_requests': 'किराये के अनुरोध',
    'requester_name': 'अनुरोधकर्ता का नाम',
    'requester_phone': 'फोन',
    'dates': 'तारीखें',
    'status': 'स्थिति',
    'accept': 'स्वीकार करें',
    'reject': 'अस्वीकार करें',
    'pending': 'लंबित',
    'approved': 'अनुमोदित',
    'rejected': 'अस्वीकृत',
    'no_requests': 'अभी तक कोई किराये का अनुरोध नहीं है',

    // Validation Messages
    'enter_name': 'कृपया अपना नाम दर्ज करें',
    'enter_phone': 'कृपया अपना फोन नंबर दर्ज करें',
    'enter_password': 'कृपया अपना पासवर्ड दर्ज करें',
  };

  // Marathi Translations
  static const Map<String, String> mr = {
    // General
    'app_title': 'कृषी कनेक्ट+',
    'tagline': 'शेतकरी आणि कामगारांना जोडणे',
    'language': 'भाषा',
    'select_language': 'भाषा निवडा',
    'ok': 'ठीक आहे',
    'cancel': 'रद्द करा',
    'back': 'परत',
    'logout': 'लॉगआउट करा',
    'settings': 'सेटिंग्ज',

    // Login Screen
    'select_role': 'आपली भूमिका निवडा',
    'farmer': 'शेतकरी',
    'worker': 'कामगार',
    'equipment_owner': 'उपकरण मालक',
    'full_name': 'पूर्ण नाव',
    'phone_number': 'फोन क्रमांक',
    'password': 'पासवर्ड',
    'login': 'लॉगिन करा',
    'sign_up': 'साइन अप करा',
    'dont_have_account': 'खाते नाही?',
    'please_fill_all_fields': 'कृपया सर्व क्षेत्र भरा',

    // Farmer Dashboard
    'post_job': 'नोकरी पोस्ट करा',
    'my_jobs': 'माझ्या नोकऱ्या',
    'equipment': 'उपकरण',
    'post_a_new_job': 'नवीन नोकरी पोस्ट करा',
    'select_job_type': 'नोकरीचा प्रकार निवडा',
    'plowing': 'मुरुम',
    'sowing': 'बीज पेरणे',
    'harvesting': 'कापणी',
    'maintenance': 'देखभाल',
    'job_title': 'काम शीर्षक',
    'location': 'स्थान',
    'wage': 'दैनिक मजदूरी',
    'description': 'वर्णन',
    'post': 'पोस्ट करा',
    'voice_input': 'आवाज इनपुट',
    'posted_on': 'वर पोस्ट केले',
    'active': 'सक्रिय',
    'inactive': 'निष्क्रिय',
    'no_jobs_posted': 'अजून कोणतीही नोकरी पोस्ट केली नाही',

    // Worker Dashboard
    'find_jobs': 'नोकऱ्या शोधा',
    'all': 'सर्व',
    'apply_now': 'आता अर्ज करा',
    'applied': 'अर्ज केले',
    'farmer_name': 'शेतकऱ्याचे नाव',
    'job_type': 'नोकरीचा प्रकार',
    'no_jobs_available': 'कोणतीही नोकरी उपलब्ध नाही',
    'view_equipment': 'उपकरण पहा',

    // Equipment Screen
    'equipment_rental': 'उपकरण भाडेतल्ली',
    'rent_equipment': 'उपकरण भाडेतल्ली घ्या',
    'available': 'उपलब्ध',
    'unavailable': 'अनुपलब्ध',
    'price_per_day': 'किंमत/दिन',
    'request_rental': 'भाडेतल्लीचा विनंती करा',
    'start_date': 'प्रारंभ दिनांक',
    'end_date': 'शेवटचा दिनांक',
    'total_price': 'एकूण किंमत',
    'confirm_request': 'विनंती खात्री करा',
    'rental_requested': 'भाडेतल्लीचा विनंती!',
    'select_dates': 'कृपया तारीख निवडा',
    'tractor': 'ट्रॅक्टर',
    'thresher': 'थ्रेशर',
    'plow': 'नांगर',
    'harrow': 'हरो',

    // Equipment Owner Dashboard
    'add_equipment': 'उपकरण जोडा',
    'requests': 'विनंत्या',
    'equipment_type': 'उपकरणाचा प्रकार',
    'add_new_equipment': 'नवीन उपकरण जोडा',
    'equipment_name': 'उपकरणाचे नाव',
    'my_equipment': 'माझे उपकरण',
    'rental_requests': 'भाडेतल्लीच्या विनंत्या',
    'requester_name': 'विनंतीकर्त्याचे नाव',
    'requester_phone': 'फोन',
    'dates': 'तारीखा',
    'status': 'स्थिती',
    'accept': 'स्वीकार करा',
    'reject': 'नाकारा',
    'pending': 'प्रलंबित',
    'approved': 'मंजूर',
    'rejected': 'नाकारलेला',
    'no_requests': 'अजून कोणतीही भाडेतल्लीची विनंती नाही',

    // Validation Messages
    'enter_name': 'कृपया आपले नाव प्रविष्ट करा',
    'enter_phone': 'कृपया आपला फोन क्रमांक प्रविष्ट करा',
    'enter_password': 'कृपया आपला पासवर्ड प्रविष्ट करा',
  };

  // Get translation based on language code
  static String getText(String key, String languageCode) {
    final Map<String, String> translations;
    
    switch (languageCode) {
      case 'hi':
        translations = hi;
        break;
      case 'mr':
        translations = mr;
        break;
      case 'en':
      default:
        translations = en;
    }

    return translations[key] ?? key; // Return key if translation not found
  }
}

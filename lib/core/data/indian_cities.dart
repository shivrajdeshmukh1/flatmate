class IndianCity {
  const IndianCity({
    required this.name,
    required this.state,
    required this.lat,
    required this.lng,
    this.isPopular = false,
  });

  final String name;
  final String state;
  final double lat;
  final double lng;
  final bool isPopular;
}

/// Comprehensive directory of cities across all 28 Indian States and 8 Union Territories.
abstract final class IndianCities {
  static const List<IndianCity> all = [
    // Popular Metros & Major Hubs
    IndianCity(name: 'Bengaluru', state: 'Karnataka', lat: 12.9716, lng: 77.5946, isPopular: true),
    IndianCity(name: 'Mumbai', state: 'Maharashtra', lat: 19.0760, lng: 72.8777, isPopular: true),
    IndianCity(name: 'New Delhi', state: 'Delhi', lat: 28.6139, lng: 77.2090, isPopular: true),
    IndianCity(name: 'Hyderabad', state: 'Telangana', lat: 17.3850, lng: 78.4867, isPopular: true),
    IndianCity(name: 'Pune', state: 'Maharashtra', lat: 18.5204, lng: 73.8567, isPopular: true),
    IndianCity(name: 'Chennai', state: 'Tamil Nadu', lat: 13.0827, lng: 80.2707, isPopular: true),
    IndianCity(name: 'Kolkata', state: 'West Bengal', lat: 22.5726, lng: 88.3639, isPopular: true),
    IndianCity(name: 'Gurugram', state: 'Haryana', lat: 28.4595, lng: 77.0266, isPopular: true),
    IndianCity(name: 'Noida', state: 'Uttar Pradesh', lat: 28.5355, lng: 77.3910, isPopular: true),
    IndianCity(name: 'Ahmedabad', state: 'Gujarat', lat: 23.0225, lng: 72.5714, isPopular: true),
    IndianCity(name: 'Jaipur', state: 'Rajasthan', lat: 26.9124, lng: 75.7873, isPopular: true),
    IndianCity(name: 'Kochi', state: 'Kerala', lat: 9.9312, lng: 76.2673, isPopular: true),
    IndianCity(name: 'Chandigarh', state: 'Chandigarh', lat: 30.7333, lng: 76.7794, isPopular: true),

    // Andhra Pradesh
    IndianCity(name: 'Visakhapatnam', state: 'Andhra Pradesh', lat: 17.6868, lng: 83.2185),
    IndianCity(name: 'Vijayawada', state: 'Andhra Pradesh', lat: 16.5062, lng: 80.6480),
    IndianCity(name: 'Guntur', state: 'Andhra Pradesh', lat: 16.3067, lng: 80.4365),
    IndianCity(name: 'Tirupati', state: 'Andhra Pradesh', lat: 13.6288, lng: 79.4192),
    IndianCity(name: 'Nellore', state: 'Andhra Pradesh', lat: 14.4426, lng: 79.9865),
    IndianCity(name: 'Kurnool', state: 'Andhra Pradesh', lat: 15.8281, lng: 78.0373),
    IndianCity(name: 'Rajahmundry', state: 'Andhra Pradesh', lat: 17.0005, lng: 81.8040),
    IndianCity(name: 'Kakinada', state: 'Andhra Pradesh', lat: 16.9891, lng: 82.2475),
    IndianCity(name: 'Anantapur', state: 'Andhra Pradesh', lat: 14.6819, lng: 77.6006),
    IndianCity(name: 'Kadapa', state: 'Andhra Pradesh', lat: 14.4673, lng: 78.8242),
    IndianCity(name: 'Eluru', state: 'Andhra Pradesh', lat: 16.7107, lng: 81.0952),
    IndianCity(name: 'Ongole', state: 'Andhra Pradesh', lat: 15.5057, lng: 80.0499),
    IndianCity(name: 'Vizianagaram', state: 'Andhra Pradesh', lat: 18.1067, lng: 83.3956),
    IndianCity(name: 'Amaravati', state: 'Andhra Pradesh', lat: 16.5131, lng: 80.5165),
    IndianCity(name: 'Chittoor', state: 'Andhra Pradesh', lat: 13.2172, lng: 79.1003),
    IndianCity(name: 'Machilipatnam', state: 'Andhra Pradesh', lat: 16.1875, lng: 81.1389),
    IndianCity(name: 'Srikakulam', state: 'Andhra Pradesh', lat: 18.2949, lng: 83.8938),
    IndianCity(name: 'Tenali', state: 'Andhra Pradesh', lat: 16.2428, lng: 80.6400),

    // Arunachal Pradesh
    IndianCity(name: 'Itanagar', state: 'Arunachal Pradesh', lat: 27.0844, lng: 93.6053),
    IndianCity(name: 'Naharlagun', state: 'Arunachal Pradesh', lat: 27.1047, lng: 93.6951),
    IndianCity(name: 'Pasighat', state: 'Arunachal Pradesh', lat: 28.0660, lng: 95.3263),
    IndianCity(name: 'Tawang', state: 'Arunachal Pradesh', lat: 27.5861, lng: 91.8594),
    IndianCity(name: 'Ziro', state: 'Arunachal Pradesh', lat: 27.5449, lng: 93.8196),

    // Assam
    IndianCity(name: 'Guwahati', state: 'Assam', lat: 26.1445, lng: 91.7362),
    IndianCity(name: 'Silchar', state: 'Assam', lat: 24.8333, lng: 92.7789),
    IndianCity(name: 'Dibrugarh', state: 'Assam', lat: 27.4728, lng: 94.9120),
    IndianCity(name: 'Jorhat', state: 'Assam', lat: 26.7509, lng: 94.2037),
    IndianCity(name: 'Nagaon', state: 'Assam', lat: 26.3480, lng: 92.6840),
    IndianCity(name: 'Tinsukia', state: 'Assam', lat: 27.4886, lng: 95.3558),
    IndianCity(name: 'Tezpur', state: 'Assam', lat: 26.6528, lng: 92.7926),
    IndianCity(name: 'Bongaigaon', state: 'Assam', lat: 26.4770, lng: 90.5582),
    IndianCity(name: 'Sivasagar', state: 'Assam', lat: 26.9826, lng: 94.6425),
    IndianCity(name: 'Karimganj', state: 'Assam', lat: 24.8698, lng: 92.3563),

    // Bihar
    IndianCity(name: 'Patna', state: 'Bihar', lat: 25.5941, lng: 85.1376),
    IndianCity(name: 'Gaya', state: 'Bihar', lat: 24.7914, lng: 85.0002),
    IndianCity(name: 'Bhagalpur', state: 'Bihar', lat: 25.2425, lng: 86.9842),
    IndianCity(name: 'Muzaffarpur', state: 'Bihar', lat: 26.1197, lng: 85.3910),
    IndianCity(name: 'Purnia', state: 'Bihar', lat: 25.7771, lng: 87.4753),
    IndianCity(name: 'Darbhanga', state: 'Bihar', lat: 26.1542, lng: 85.8918),
    IndianCity(name: 'Bihar Sharif', state: 'Bihar', lat: 25.2048, lng: 85.5173),
    IndianCity(name: 'Arrah', state: 'Bihar', lat: 25.5560, lng: 84.6603),
    IndianCity(name: 'Begusarai', state: 'Bihar', lat: 25.4182, lng: 86.1272),
    IndianCity(name: 'Katihar', state: 'Bihar', lat: 25.5393, lng: 87.5718),
    IndianCity(name: 'Munger', state: 'Bihar', lat: 25.3708, lng: 86.4734),
    IndianCity(name: 'Chapra', state: 'Bihar', lat: 25.7796, lng: 84.7499),
    IndianCity(name: 'Saharsa', state: 'Bihar', lat: 25.8835, lng: 86.6006),
    IndianCity(name: 'Sasaram', state: 'Bihar', lat: 24.9488, lng: 84.0312),
    IndianCity(name: 'Hajipur', state: 'Bihar', lat: 25.6892, lng: 85.2089),

    // Chhattisgarh
    IndianCity(name: 'Raipur', state: 'Chhattisgarh', lat: 21.2514, lng: 81.6296),
    IndianCity(name: 'Bhilai', state: 'Chhattisgarh', lat: 21.1938, lng: 81.3509),
    IndianCity(name: 'Bilaspur', state: 'Chhattisgarh', lat: 22.0797, lng: 82.1409),
    IndianCity(name: 'Korba', state: 'Chhattisgarh', lat: 22.3595, lng: 82.7501),
    IndianCity(name: 'Durg', state: 'Chhattisgarh', lat: 21.1904, lng: 81.2849),
    IndianCity(name: 'Rajnandgaon', state: 'Chhattisgarh', lat: 21.0972, lng: 81.0310),
    IndianCity(name: 'Jagdalpur', state: 'Chhattisgarh', lat: 19.0748, lng: 82.0086),
    IndianCity(name: 'Ambikapur', state: 'Chhattisgarh', lat: 23.1189, lng: 83.1950),
    IndianCity(name: 'Raigarh', state: 'Chhattisgarh', lat: 21.8974, lng: 83.3950),

    // Goa
    IndianCity(name: 'Panaji', state: 'Goa', lat: 15.4909, lng: 73.8278),
    IndianCity(name: 'Margao', state: 'Goa', lat: 15.2832, lng: 73.9862),
    IndianCity(name: 'Vasco da Gama', state: 'Goa', lat: 15.3982, lng: 73.8113),
    IndianCity(name: 'Mapusa', state: 'Goa', lat: 15.5937, lng: 73.8142),
    IndianCity(name: 'Ponda', state: 'Goa', lat: 15.4027, lng: 74.0078),

    // Gujarat
    IndianCity(name: 'Surat', state: 'Gujarat', lat: 21.1702, lng: 72.8311),
    IndianCity(name: 'Vadodara', state: 'Gujarat', lat: 22.3072, lng: 73.1812),
    IndianCity(name: 'Rajkot', state: 'Gujarat', lat: 22.3039, lng: 70.8022),
    IndianCity(name: 'Gandhinagar', state: 'Gujarat', lat: 23.2156, lng: 72.6369),
    IndianCity(name: 'Bhavnagar', state: 'Gujarat', lat: 21.7645, lng: 72.1519),
    IndianCity(name: 'Jamnagar', state: 'Gujarat', lat: 22.4707, lng: 70.0577),
    IndianCity(name: 'Junagadh', state: 'Gujarat', lat: 21.5222, lng: 70.4579),
    IndianCity(name: 'Anand', state: 'Gujarat', lat: 22.5645, lng: 72.9289),
    IndianCity(name: 'Navsari', state: 'Gujarat', lat: 20.9467, lng: 72.9520),
    IndianCity(name: 'Morbi', state: 'Gujarat', lat: 22.8173, lng: 70.8377),
    IndianCity(name: 'Mehsana', state: 'Gujarat', lat: 23.5880, lng: 72.3693),
    IndianCity(name: 'Bharuch', state: 'Gujarat', lat: 21.7051, lng: 72.9959),
    IndianCity(name: 'Vapi', state: 'Gujarat', lat: 20.3893, lng: 72.9106),
    IndianCity(name: 'Gandhidham', state: 'Gujarat', lat: 23.0753, lng: 70.1337),
    IndianCity(name: 'Bhuj', state: 'Gujarat', lat: 23.2420, lng: 69.6669),
    IndianCity(name: 'Nadiad', state: 'Gujarat', lat: 22.6916, lng: 72.8634),
    IndianCity(name: 'Porbandar', state: 'Gujarat', lat: 21.6417, lng: 69.6293),
    IndianCity(name: 'Valsad', state: 'Gujarat', lat: 20.5992, lng: 72.9342),

    // Haryana
    IndianCity(name: 'Faridabad', state: 'Haryana', lat: 28.4089, lng: 77.3178),
    IndianCity(name: 'Panipat', state: 'Haryana', lat: 29.3909, lng: 76.9635),
    IndianCity(name: 'Ambala', state: 'Haryana', lat: 30.3782, lng: 76.7767),
    IndianCity(name: 'Karnal', state: 'Haryana', lat: 29.6857, lng: 76.9905),
    IndianCity(name: 'Rohtak', state: 'Haryana', lat: 28.8955, lng: 76.6066),
    IndianCity(name: 'Hisar', state: 'Haryana', lat: 29.1492, lng: 75.7217),
    IndianCity(name: 'Sonipat', state: 'Haryana', lat: 28.9931, lng: 77.0151),
    IndianCity(name: 'Panchkula', state: 'Haryana', lat: 30.6942, lng: 76.8606),
    IndianCity(name: 'Yamunanagar', state: 'Haryana', lat: 30.1290, lng: 77.2674),
    IndianCity(name: 'Kurukshetra', state: 'Haryana', lat: 29.9695, lng: 76.8783),
    IndianCity(name: 'Sirsa', state: 'Haryana', lat: 29.5321, lng: 75.0318),
    IndianCity(name: 'Rewari', state: 'Haryana', lat: 28.1990, lng: 76.6194),
    IndianCity(name: 'Bhiwani', state: 'Haryana', lat: 28.7975, lng: 76.1322),

    // Himachal Pradesh
    IndianCity(name: 'Shimla', state: 'Himachal Pradesh', lat: 31.1048, lng: 77.1734),
    IndianCity(name: 'Dharamshala', state: 'Himachal Pradesh', lat: 32.2190, lng: 76.3234),
    IndianCity(name: 'Manali', state: 'Himachal Pradesh', lat: 32.2432, lng: 77.1892),
    IndianCity(name: 'Solan', state: 'Himachal Pradesh', lat: 30.9045, lng: 77.0967),
    IndianCity(name: 'Mandi', state: 'Himachal Pradesh', lat: 31.7087, lng: 76.9320),
    IndianCity(name: 'Kullu', state: 'Himachal Pradesh', lat: 31.9579, lng: 77.1095),
    IndianCity(name: 'Baddi', state: 'Himachal Pradesh', lat: 30.9578, lng: 76.7914),
    IndianCity(name: 'Una', state: 'Himachal Pradesh', lat: 31.4685, lng: 76.2708),
    IndianCity(name: 'Hamirpur', state: 'Himachal Pradesh', lat: 31.6862, lng: 76.5213),

    // Jharkhand
    IndianCity(name: 'Ranchi', state: 'Jharkhand', lat: 23.3441, lng: 85.3096),
    IndianCity(name: 'Jamshedpur', state: 'Jharkhand', lat: 22.8046, lng: 86.2029),
    IndianCity(name: 'Dhanbad', state: 'Jharkhand', lat: 23.7957, lng: 86.4304),
    IndianCity(name: 'Bokaro', state: 'Jharkhand', lat: 23.6693, lng: 86.1511),
    IndianCity(name: 'Deoghar', state: 'Jharkhand', lat: 24.4828, lng: 86.6952),
    IndianCity(name: 'Hazaribagh', state: 'Jharkhand', lat: 23.9925, lng: 85.3637),
    IndianCity(name: 'Giridih', state: 'Jharkhand', lat: 24.1913, lng: 86.3009),
    IndianCity(name: 'Ramgarh', state: 'Jharkhand', lat: 23.6305, lng: 85.5150),

    // Karnataka
    IndianCity(name: 'Mysuru', state: 'Karnataka', lat: 12.2958, lng: 76.6394),
    IndianCity(name: 'Mangaluru', state: 'Karnataka', lat: 12.9141, lng: 74.8560),
    IndianCity(name: 'Hubballi', state: 'Karnataka', lat: 15.3647, lng: 75.1240),
    IndianCity(name: 'Dharwad', state: 'Karnataka', lat: 15.4589, lng: 75.0078),
    IndianCity(name: 'Belagavi', state: 'Karnataka', lat: 15.8497, lng: 74.4977),
    IndianCity(name: 'Kalaburagi', state: 'Karnataka', lat: 17.3297, lng: 76.8343),
    IndianCity(name: 'Davanagere', state: 'Karnataka', lat: 14.4644, lng: 75.9218),
    IndianCity(name: 'Ballari', state: 'Karnataka', lat: 15.1394, lng: 76.9214),
    IndianCity(name: 'Vijayapura', state: 'Karnataka', lat: 16.8302, lng: 75.7100),
    IndianCity(name: 'Shivamogga', state: 'Karnataka', lat: 13.9299, lng: 75.5681),
    IndianCity(name: 'Tumakuru', state: 'Karnataka', lat: 13.3379, lng: 77.1173),
    IndianCity(name: 'Udupi', state: 'Karnataka', lat: 13.3409, lng: 74.7421),
    IndianCity(name: 'Manipal', state: 'Karnataka', lat: 13.3525, lng: 74.7868),
    IndianCity(name: 'Hassan', state: 'Karnataka', lat: 13.0033, lng: 76.1004),
    IndianCity(name: 'Raichur', state: 'Karnataka', lat: 16.2120, lng: 77.3439),
    IndianCity(name: 'Bidar', state: 'Karnataka', lat: 17.9104, lng: 77.5199),
    IndianCity(name: 'Hospet', state: 'Karnataka', lat: 15.2689, lng: 76.3909),

    // Kerala
    IndianCity(name: 'Thiruvananthapuram', state: 'Kerala', lat: 8.5241, lng: 76.9366),
    IndianCity(name: 'Kozhikode', state: 'Kerala', lat: 11.2588, lng: 75.7804),
    IndianCity(name: 'Thrissur', state: 'Kerala', lat: 10.5276, lng: 76.2144),
    IndianCity(name: 'Kollam', state: 'Kerala', lat: 8.8932, lng: 76.6141),
    IndianCity(name: 'Kannur', state: 'Kerala', lat: 11.8745, lng: 75.3704),
    IndianCity(name: 'Kottayam', state: 'Kerala', lat: 9.5916, lng: 76.5222),
    IndianCity(name: 'Alappuzha', state: 'Kerala', lat: 9.4981, lng: 76.3388),
    IndianCity(name: 'Palakkad', state: 'Kerala', lat: 10.7867, lng: 76.6548),
    IndianCity(name: 'Malappuram', state: 'Kerala', lat: 11.0510, lng: 76.0711),
    IndianCity(name: 'Kasaragod', state: 'Kerala', lat: 12.4996, lng: 74.9869),
    IndianCity(name: 'Pathanamthitta', state: 'Kerala', lat: 9.2648, lng: 76.7870),
    IndianCity(name: 'Idukki', state: 'Kerala', lat: 9.8494, lng: 76.9700),
    IndianCity(name: 'Wayanad', state: 'Kerala', lat: 11.6854, lng: 76.1320),

    // Madhya Pradesh
    IndianCity(name: 'Indore', state: 'Madhya Pradesh', lat: 22.7196, lng: 75.8577),
    IndianCity(name: 'Bhopal', state: 'Madhya Pradesh', lat: 23.2599, lng: 77.4126),
    IndianCity(name: 'Jabalpur', state: 'Madhya Pradesh', lat: 23.1815, lng: 79.9864),
    IndianCity(name: 'Gwalior', state: 'Madhya Pradesh', lat: 26.2183, lng: 78.1828),
    IndianCity(name: 'Ujjain', state: 'Madhya Pradesh', lat: 23.1765, lng: 75.7885),
    IndianCity(name: 'Sagar', state: 'Madhya Pradesh', lat: 23.8388, lng: 78.7378),
    IndianCity(name: 'Dewas', state: 'Madhya Pradesh', lat: 22.9676, lng: 76.0534),
    IndianCity(name: 'Satna', state: 'Madhya Pradesh', lat: 24.6005, lng: 80.8322),
    IndianCity(name: 'Ratlam', state: 'Madhya Pradesh', lat: 23.3315, lng: 75.0367),
    IndianCity(name: 'Rewa', state: 'Madhya Pradesh', lat: 24.5362, lng: 81.3037),
    IndianCity(name: 'Katni', state: 'Madhya Pradesh', lat: 23.8343, lng: 80.3894),
    IndianCity(name: 'Singrauli', state: 'Madhya Pradesh', lat: 24.1992, lng: 82.6645),
    IndianCity(name: 'Khandwa', state: 'Madhya Pradesh', lat: 21.8314, lng: 76.3498),
    IndianCity(name: 'Chhindwara', state: 'Madhya Pradesh', lat: 22.0574, lng: 78.9382),

    // Maharashtra
    IndianCity(name: 'Nagpur', state: 'Maharashtra', lat: 21.1458, lng: 79.0882),
    IndianCity(name: 'Thane', state: 'Maharashtra', lat: 19.2183, lng: 72.9781),
    IndianCity(name: 'Navi Mumbai', state: 'Maharashtra', lat: 19.0330, lng: 73.0297),
    IndianCity(name: 'Nashik', state: 'Maharashtra', lat: 19.9975, lng: 73.7898),
    IndianCity(name: 'Chhatrapati Sambhajinagar', state: 'Maharashtra', lat: 19.8762, lng: 75.3433),
    IndianCity(name: 'Solapur', state: 'Maharashtra', lat: 17.6599, lng: 75.9064),
    IndianCity(name: 'Kolhapur', state: 'Maharashtra', lat: 16.7050, lng: 74.2433),
    IndianCity(name: 'Amravati', state: 'Maharashtra', lat: 20.9320, lng: 77.7523),
    IndianCity(name: 'Kalyan-Dombivli', state: 'Maharashtra', lat: 19.2403, lng: 73.1305),
    IndianCity(name: 'Vasai-Virar', state: 'Maharashtra', lat: 19.3919, lng: 72.8397),
    IndianCity(name: 'Pimpri-Chinchwad', state: 'Maharashtra', lat: 18.6298, lng: 73.7997),
    IndianCity(name: 'Sangli', state: 'Maharashtra', lat: 16.8524, lng: 74.5815),
    IndianCity(name: 'Jalgaon', state: 'Maharashtra', lat: 21.0077, lng: 75.5626),
    IndianCity(name: 'Akola', state: 'Maharashtra', lat: 20.7002, lng: 77.0082),
    IndianCity(name: 'Latur', state: 'Maharashtra', lat: 18.4088, lng: 76.5604),
    IndianCity(name: 'Nanded', state: 'Maharashtra', lat: 19.1383, lng: 77.3210),
    IndianCity(name: 'Ahmednagar', state: 'Maharashtra', lat: 19.0948, lng: 74.7480),
    IndianCity(name: 'Satara', state: 'Maharashtra', lat: 17.6805, lng: 74.0183),
    IndianCity(name: 'Ratnagiri', state: 'Maharashtra', lat: 16.9902, lng: 73.3120),
    IndianCity(name: 'Chandrapur', state: 'Maharashtra', lat: 19.9615, lng: 79.2961),

    // Manipur
    IndianCity(name: 'Imphal', state: 'Manipur', lat: 24.8170, lng: 93.9368),
    IndianCity(name: 'Thoubal', state: 'Manipur', lat: 24.6340, lng: 94.0124),
    IndianCity(name: 'Bishnupur', state: 'Manipur', lat: 24.6290, lng: 93.7652),

    // Meghalaya
    IndianCity(name: 'Shillong', state: 'Meghalaya', lat: 25.5788, lng: 91.8933),
    IndianCity(name: 'Tura', state: 'Meghalaya', lat: 25.5141, lng: 90.2024),

    // Mizoram
    IndianCity(name: 'Aizawl', state: 'Mizoram', lat: 23.7271, lng: 92.7176),
    IndianCity(name: 'Lunglei', state: 'Mizoram', lat: 22.8881, lng: 92.7347),

    // Nagaland
    IndianCity(name: 'Kohima', state: 'Nagaland', lat: 25.6751, lng: 94.1086),
    IndianCity(name: 'Dimapur', state: 'Nagaland', lat: 25.9063, lng: 93.7276),
    IndianCity(name: 'Mokokchung', state: 'Nagaland', lat: 26.3249, lng: 94.5139),

    // Odisha
    IndianCity(name: 'Bhubaneswar', state: 'Odisha', lat: 20.2961, lng: 85.8245),
    IndianCity(name: 'Cuttack', state: 'Odisha', lat: 20.4625, lng: 85.8830),
    IndianCity(name: 'Rourkela', state: 'Odisha', lat: 22.2604, lng: 84.8536),
    IndianCity(name: 'Berhampur', state: 'Odisha', lat: 19.3150, lng: 84.7941),
    IndianCity(name: 'Sambalpur', state: 'Odisha', lat: 21.4669, lng: 83.9812),
    IndianCity(name: 'Puri', state: 'Odisha', lat: 19.8135, lng: 85.8312),
    IndianCity(name: 'Balasore', state: 'Odisha', lat: 21.4934, lng: 86.9135),
    IndianCity(name: 'Jharsuguda', state: 'Odisha', lat: 21.8554, lng: 84.0062),

    // Punjab
    IndianCity(name: 'Ludhiana', state: 'Punjab', lat: 30.9010, lng: 75.8573),
    IndianCity(name: 'Amritsar', state: 'Punjab', lat: 31.6340, lng: 74.8723),
    IndianCity(name: 'Jalandhar', state: 'Punjab', lat: 31.3260, lng: 75.5762),
    IndianCity(name: 'Patiala', state: 'Punjab', lat: 30.3398, lng: 76.3869),
    IndianCity(name: 'Mohali', state: 'Punjab', lat: 30.7046, lng: 76.7179),
    IndianCity(name: 'Bathinda', state: 'Punjab', lat: 30.2110, lng: 74.9455),
    IndianCity(name: 'Pathankot', state: 'Punjab', lat: 32.2643, lng: 75.6421),
    IndianCity(name: 'Hoshiarpur', state: 'Punjab', lat: 31.5143, lng: 75.9115),
    IndianCity(name: 'Moga', state: 'Punjab', lat: 30.8230, lng: 75.1734),
    IndianCity(name: 'Zirakpur', state: 'Punjab', lat: 30.6425, lng: 76.8173),

    // Rajasthan
    IndianCity(name: 'Jodhpur', state: 'Rajasthan', lat: 26.2389, lng: 73.0243),
    IndianCity(name: 'Udaipur', state: 'Rajasthan', lat: 24.5854, lng: 73.7125),
    IndianCity(name: 'Kota', state: 'Rajasthan', lat: 25.2138, lng: 75.8648),
    IndianCity(name: 'Bikaner', state: 'Rajasthan', lat: 28.0229, lng: 73.3119),
    IndianCity(name: 'Ajmer', state: 'Rajasthan', lat: 26.4499, lng: 74.6399),
    IndianCity(name: 'Bhilwara', state: 'Rajasthan', lat: 25.3407, lng: 74.6313),
    IndianCity(name: 'Alwar', state: 'Rajasthan', lat: 27.5530, lng: 76.6346),
    IndianCity(name: 'Bhiwadi', state: 'Rajasthan', lat: 28.2096, lng: 76.8606),
    IndianCity(name: 'Sikar', state: 'Rajasthan', lat: 27.6094, lng: 75.1399),
    IndianCity(name: 'Bharatpur', state: 'Rajasthan', lat: 27.2152, lng: 77.5030),
    IndianCity(name: 'Pali', state: 'Rajasthan', lat: 25.7711, lng: 73.3234),
    IndianCity(name: 'Sri Ganganagar', state: 'Rajasthan', lat: 29.9038, lng: 73.8772),
    IndianCity(name: 'Jaisalmer', state: 'Rajasthan', lat: 26.9157, lng: 70.9083),
    IndianCity(name: 'Pushkar', state: 'Rajasthan', lat: 26.4897, lng: 74.5511),

    // Sikkim
    IndianCity(name: 'Gangtok', state: 'Sikkim', lat: 27.3389, lng: 88.6065),
    IndianCity(name: 'Namchi', state: 'Sikkim', lat: 27.1670, lng: 88.3636),

    // Tamil Nadu
    IndianCity(name: 'Coimbatore', state: 'Tamil Nadu', lat: 11.0168, lng: 76.9558),
    IndianCity(name: 'Madurai', state: 'Tamil Nadu', lat: 9.9252, lng: 78.1198),
    IndianCity(name: 'Tiruchirappalli', state: 'Tamil Nadu', lat: 10.7905, lng: 78.7047),
    IndianCity(name: 'Salem', state: 'Tamil Nadu', lat: 11.6643, lng: 78.1460),
    IndianCity(name: 'Tirunelveli', state: 'Tamil Nadu', lat: 8.7139, lng: 77.7567),
    IndianCity(name: 'Tiruppur', state: 'Tamil Nadu', lat: 11.1085, lng: 77.3411),
    IndianCity(name: 'Vellore', state: 'Tamil Nadu', lat: 12.9165, lng: 79.1325),
    IndianCity(name: 'Erode', state: 'Tamil Nadu', lat: 11.3410, lng: 77.7172),
    IndianCity(name: 'Thoothukudi', state: 'Tamil Nadu', lat: 8.7642, lng: 78.1348),
    IndianCity(name: 'Dindigul', state: 'Tamil Nadu', lat: 10.3673, lng: 77.9803),
    IndianCity(name: 'Thanjavur', state: 'Tamil Nadu', lat: 10.7870, lng: 79.1378),
    IndianCity(name: 'Hosur', state: 'Tamil Nadu', lat: 12.7409, lng: 77.8253),
    IndianCity(name: 'Nagercoil', state: 'Tamil Nadu', lat: 8.1833, lng: 77.4119),
    IndianCity(name: 'Kanchipuram', state: 'Tamil Nadu', lat: 12.8342, lng: 79.7036),
    IndianCity(name: 'Karur', state: 'Tamil Nadu', lat: 10.9601, lng: 78.0766),
    IndianCity(name: 'Ooty', state: 'Tamil Nadu', lat: 11.4102, lng: 76.6950),

    // Telangana
    IndianCity(name: 'Warangal', state: 'Telangana', lat: 17.9689, lng: 79.5941),
    IndianCity(name: 'Nizamabad', state: 'Telangana', lat: 18.6725, lng: 78.0941),
    IndianCity(name: 'Karimnagar', state: 'Telangana', lat: 18.4386, lng: 79.1288),
    IndianCity(name: 'Khammam', state: 'Telangana', lat: 17.2473, lng: 80.1514),
    IndianCity(name: 'Ramagundam', state: 'Telangana', lat: 18.7557, lng: 79.4744),
    IndianCity(name: 'Mahbubnagar', state: 'Telangana', lat: 16.7488, lng: 78.0035),
    IndianCity(name: 'Secunderabad', state: 'Telangana', lat: 17.4399, lng: 78.4983),
    IndianCity(name: 'Nalgonda', state: 'Telangana', lat: 17.0575, lng: 79.2684),

    // Tripura
    IndianCity(name: 'Agartala', state: 'Tripura', lat: 23.8315, lng: 91.2868),
    IndianCity(name: 'Udaipur (Tripura)', state: 'Tripura', lat: 23.5333, lng: 91.4833),

    // Uttar Pradesh
    IndianCity(name: 'Lucknow', state: 'Uttar Pradesh', lat: 26.8467, lng: 80.9462),
    IndianCity(name: 'Kanpur', state: 'Uttar Pradesh', lat: 26.4499, lng: 80.3319),
    IndianCity(name: 'Ghaziabad', state: 'Uttar Pradesh', lat: 28.6692, lng: 77.4538),
    IndianCity(name: 'Greater Noida', state: 'Uttar Pradesh', lat: 28.4744, lng: 77.5040),
    IndianCity(name: 'Agra', state: 'Uttar Pradesh', lat: 27.1767, lng: 78.0081),
    IndianCity(name: 'Varanasi', state: 'Uttar Pradesh', lat: 25.3176, lng: 82.9739),
    IndianCity(name: 'Prayagraj', state: 'Uttar Pradesh', lat: 25.4358, lng: 81.8463),
    IndianCity(name: 'Meerut', state: 'Uttar Pradesh', lat: 28.9845, lng: 77.7064),
    IndianCity(name: 'Bareilly', state: 'Uttar Pradesh', lat: 28.3670, lng: 79.4304),
    IndianCity(name: 'Aligarh', state: 'Uttar Pradesh', lat: 27.8974, lng: 78.0880),
    IndianCity(name: 'Moradabad', state: 'Uttar Pradesh', lat: 28.8386, lng: 78.7733),
    IndianCity(name: 'Gorakhpur', state: 'Uttar Pradesh', lat: 26.7606, lng: 83.3732),
    IndianCity(name: 'Jhansi', state: 'Uttar Pradesh', lat: 25.4484, lng: 78.5685),
    IndianCity(name: 'Mathura', state: 'Uttar Pradesh', lat: 27.4924, lng: 77.6737),
    IndianCity(name: 'Ayodhya', state: 'Uttar Pradesh', lat: 26.7922, lng: 82.1998),
    IndianCity(name: 'Saharanpur', state: 'Uttar Pradesh', lat: 29.9680, lng: 77.5552),
    IndianCity(name: 'Firozabad', state: 'Uttar Pradesh', lat: 27.1591, lng: 78.3957),
    IndianCity(name: 'Muzaffarnagar', state: 'Uttar Pradesh', lat: 29.4727, lng: 77.7085),

    // Uttarakhand
    IndianCity(name: 'Dehradun', state: 'Uttarakhand', lat: 30.3165, lng: 78.0322),
    IndianCity(name: 'Haridwar', state: 'Uttarakhand', lat: 29.9457, lng: 78.1642),
    IndianCity(name: 'Rishikesh', state: 'Uttarakhand', lat: 30.0869, lng: 78.2676),
    IndianCity(name: 'Haldwani', state: 'Uttarakhand', lat: 29.2183, lng: 79.5130),
    IndianCity(name: 'Roorkee', state: 'Uttarakhand', lat: 29.8543, lng: 77.8880),
    IndianCity(name: 'Nainital', state: 'Uttarakhand', lat: 29.3919, lng: 79.4542),
    IndianCity(name: 'Rudrapur', state: 'Uttarakhand', lat: 28.9875, lng: 79.4141),
    IndianCity(name: 'Kashipur', state: 'Uttarakhand', lat: 29.2104, lng: 78.9619),

    // West Bengal
    IndianCity(name: 'Howrah', state: 'West Bengal', lat: 22.5958, lng: 88.2636),
    IndianCity(name: 'Siliguri', state: 'West Bengal', lat: 26.7271, lng: 88.3953),
    IndianCity(name: 'Durgapur', state: 'West Bengal', lat: 23.5204, lng: 87.3119),
    IndianCity(name: 'Asansol', state: 'West Bengal', lat: 23.6739, lng: 86.9524),
    IndianCity(name: 'Kharagpur', state: 'West Bengal', lat: 22.3460, lng: 87.2320),
    IndianCity(name: 'Darjeeling', state: 'West Bengal', lat: 27.0410, lng: 88.2663),
    IndianCity(name: 'Malda', state: 'West Bengal', lat: 25.0108, lng: 88.1411),
    IndianCity(name: 'Bardhaman', state: 'West Bengal', lat: 23.2324, lng: 87.8615),
    IndianCity(name: 'Haldia', state: 'West Bengal', lat: 22.0667, lng: 88.0698),
    IndianCity(name: 'Kalyani', state: 'West Bengal', lat: 22.9751, lng: 88.4345),

    // Union Territories
    IndianCity(name: 'Port Blair', state: 'Andaman & Nicobar Islands', lat: 11.6234, lng: 92.7265),
    IndianCity(name: 'Daman', state: 'Dadra & Nagar Haveli and Daman & Diu', lat: 20.3974, lng: 72.8328),
    IndianCity(name: 'Silvassa', state: 'Dadra & Nagar Haveli and Daman & Diu', lat: 20.2737, lng: 73.0195),
    IndianCity(name: 'Srinagar', state: 'Jammu & Kashmir', lat: 34.0837, lng: 74.7973),
    IndianCity(name: 'Jammu', state: 'Jammu & Kashmir', lat: 32.7266, lng: 74.8570),
    IndianCity(name: 'Anantnag', state: 'Jammu & Kashmir', lat: 33.7311, lng: 75.1487),
    IndianCity(name: 'Leh', state: 'Ladakh', lat: 34.1526, lng: 77.5771),
    IndianCity(name: 'Kargil', state: 'Ladakh', lat: 34.5539, lng: 76.1349),
    IndianCity(name: 'Kavaratti', state: 'Lakshadweep', lat: 10.5593, lng: 72.6358),
    IndianCity(name: 'Puducherry', state: 'Puducherry', lat: 11.9416, lng: 79.8083),
    IndianCity(name: 'Karaikal', state: 'Puducherry', lat: 10.9254, lng: 79.8380),
  ];

  static List<IndianCity> get popular =>
      all.where((c) => c.isPopular).toList(growable: false);

  static List<String> get names =>
      all.map((c) => c.name).toList(growable: false);

  static IndianCity? byName(String name) {
    final target = name.trim().toLowerCase();
    for (final c in all) {
      if (c.name.toLowerCase() == target) return c;
    }
    return null;
  }

  static List<IndianCity> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      return [...all]..sort((a, b) => a.name.compareTo(b.name));
    }
    return all
        .where((c) =>
            c.name.toLowerCase().contains(q) ||
            c.state.toLowerCase().contains(q))
        .toList()
      ..sort((a, b) {
        final aStarts = a.name.toLowerCase().startsWith(q) ? 0 : 1;
        final bStarts = b.name.toLowerCase().startsWith(q) ? 0 : 1;
        if (aStarts != bStarts) return aStarts.compareTo(bStarts);
        return a.name.compareTo(b.name);
      });
  }

  static (double, double) coordsFor(String city, [String? area]) {
    if (area != null) {
      final areaCoord = knownAreaCoords[area];
      if (areaCoord != null) return areaCoord;
    }
    final match = byName(city);
    if (match != null) return (match.lat, match.lng);
    return (20.5937, 78.9629); // Center of India fallback
  }

  static List<String> areasFor(String city) {
    return areasByCity[city] ??
        const [
          'City Center',
          'Civil Lines',
          'Main Market',
          'Station Road',
          'University Area',
        ];
  }

  static const Map<String, List<String>> areasByCity = {
    'Bengaluru': [
      'Indiranagar',
      'Koramangala',
      'HSR Layout',
      'Bellandur',
      'Domlur',
      'Whitefield',
      'Electronic City',
      'MG Road',
      'Jayanagar',
      'Hebbal',
      'Marathahalli',
      'JP Nagar',
    ],
    'Mumbai': [
      'Bandra West',
      'Andheri West',
      'Andheri East',
      'Powai',
      'Lower Parel',
      'Juhu',
      'Dadar',
      'Malad West',
      'Goregaon',
      'Borivali',
      'Worli',
      'Chembur',
    ],
    'Pune': [
      'Koregaon Park',
      'Kalyani Nagar',
      'Viman Nagar',
      'Baner',
      'Aundh',
      'Hinjewadi',
      'Wakad',
      'Kharadi',
      'Magarpatta',
      'Kothrud',
    ],
    'New Delhi': [
      'Hauz Khas',
      'Saket',
      'South Extension',
      'Connaught Place',
      'Malviya Nagar',
      'Lajpat Nagar',
      'Dwarka',
      'Vasant Kunj',
      'Karol Bagh',
      'Rohini',
    ],
    'Gurugram': [
      'DLF Phase 1',
      'DLF Phase 3',
      'Cyber City',
      'Golf Course Road',
      'Sohna Road',
      'Sector 56',
      'Sushant Lok',
      'MG Road',
    ],
    'Noida': [
      'Sector 18',
      'Sector 62',
      'Sector 76',
      'Sector 128',
      'Sector 137',
      'Sector 44',
      'Sector 50',
    ],
    'Hyderabad': [
      'Gachibowli',
      'HITEC City',
      'Madhapur',
      'Kondapur',
      'Jubilee Hills',
      'Banjara Hills',
      'Kukatpally',
      'Begumpet',
      'Manikonda',
    ],
    'Chennai': [
      'Adyar',
      'Velachery',
      'Anna Nagar',
      'T. Nagar',
      'OMR',
      'Nungambakkam',
      'Besant Nagar',
      'Guindy',
      'Porur',
    ],
    'Kolkata': [
      'Salt Lake',
      'New Town',
      'Park Street',
      'Ballygunge',
      'Behala',
      'Jadavpur',
      'Dum Dum',
      'Alipore',
    ],
    'Ahmedabad': [
      'SG Highway',
      'Satellite',
      'Navrangpura',
      'Prahlad Nagar',
      'Bopal',
      'Vastrapur',
      'Thaltej',
    ],
    'Jaipur': [
      'Malviya Nagar',
      'Vaishali Nagar',
      'C-Scheme',
      'Mansarovar',
      'Raja Park',
      'Jagatpura',
    ],
    'Kochi': [
      'Kakkanad',
      'Edappally',
      'Panampilly Nagar',
      'Kaloor',
      'Vyttila',
      'Fort Kochi',
    ],
    'Chandigarh': [
      'Sector 17',
      'Sector 22',
      'Sector 35',
      'Sector 43',
      'Sector 15',
      'Manimajra',
    ],
    'Lucknow': [
      'Gomti Nagar',
      'Hazratganj',
      'Indira Nagar',
      'Aliganj',
      'Mahanagar',
    ],
    'Indore': [
      'Vijay Nagar',
      'Palasia',
      'Bhawarkua',
      'AB Road',
      'Super Corridor',
    ],
    'Nagpur': [
      'Dharampeth',
      'Sitabuldi',
      'Ramdaspeth',
      'Manish Nagar',
      'Trimurti Nagar',
    ],
    'Coimbatore': [
      'RS Puram',
      'Peelamedu',
      'Gandhipuram',
      'Saibaba Colony',
      'Saravanampatti',
    ],
    'Surat': [
      'Vesu',
      'Adajan',
      'City Light',
      'Piplod',
      'Athwalines',
    ],
    'Thiruvananthapuram': [
      'Technopark',
      'Kazhakkoottam',
      'Pattom',
      'Kowdiar',
      'Vazhuthacaud',
    ],
    'Bhubaneswar': [
      'Patia',
      'Saheed Nagar',
      'Jaydev Vihar',
      'Chandrasekharpur',
      'Khandagiri',
    ],
    'Visakhapatnam': [
      'MVP Colony',
      'Madhurawada',
      'Rushikonda',
      'Seethammadhara',
      'Dwaraka Nagar',
    ],
  };

  static const Map<String, (double, double)> knownAreaCoords = {
    'Indiranagar': (12.9719, 77.6412),
    'Koramangala': (12.9352, 77.6245),
    'HSR Layout': (12.9121, 77.6446),
    'Bellandur': (12.9250, 77.6762),
    'Domlur': (12.9609, 77.6387),
    'Whitefield': (12.9698, 77.7500),
    'MG Road': (12.9756, 77.6066),
    'Bandra West': (19.0596, 72.8295),
    'Andheri West': (19.1363, 72.8277),
    'Powai': (19.1176, 72.9060),
    'Lower Parel': (18.9986, 72.8300),
    'Juhu': (19.1075, 72.8263),
    'Koregaon Park': (18.5362, 73.8940),
    'Kalyani Nagar': (18.5463, 73.9033),
    'Viman Nagar': (18.5679, 73.9143),
    'Baner': (18.5590, 73.7868),
    'Aundh': (18.5580, 73.8075),
  };
}

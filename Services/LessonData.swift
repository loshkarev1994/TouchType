import Foundation

struct LessonData {
    static let lessons: [Lesson] = [
        // ============================================
        // SECTION 1: Home Row Lessons
        // ============================================
        Lesson(
            title: "Home Row - Left Hand",
            description: "Learn the home position for your left hand: A S D F",
            keys: ["A", "S", "D", "F"],
            exercises: [
                "asdf asdf asdf asdf",
                "fdsa fdsa fdsa fdsa",
                "afsd afsd dfas dfas",
                "sadf sadf fasd fasd",
                "asdf fdsa asdf fdsa asdf fdsa"
            ]
        ),
        Lesson(
            title: "Home Row - Right Hand",
            description: "Learn the home position for your right hand: J K L ;",
            keys: ["J", "K", "L", ";"],
            exercises: [
                "jkl; jkl; jkl; jkl;",
                ";lkj ;lkj ;lkj ;lkj",
                "j;lk j;lk kl;j kl;j",
                "ljk; ljk; ;kjl ;kjl",
                "jkl; ;lkj jkl; ;lkj jkl;"
            ]
        ),
        Lesson(
            title: "Home Row - Complete",
            description: "Practice the complete home row: A S D F J K L ;",
            keys: ["A", "S", "D", "F", "J", "K", "L", ";"],
            exercises: [
                "asdf jkl; asdf jkl;",
                "fdsa ;lkj fdsa ;lkj",
                "asjd fkl; asjd fkl;",
                "all fall sad lads",
                "ask dad; all salads fall"
            ]
        ),
        Lesson(
            title: "Home Row - G and H",
            description: "Add G and H to your home row skills",
            keys: ["A", "S", "D", "F", "G", "H", "J", "K", "L", ";"],
            exercises: [
                "fg hj fg hj fg hj",
                "gh fg gh fg gh fg",
                "flash flash gash gash",
                "half half hash hash",
                "glad glad hall hall flags"
            ]
        ),

        // ============================================
        // SECTION 2: Top Row Lessons
        // ============================================
        Lesson(
            title: "Top Row - Left Hand",
            description: "Learn the top row keys: Q W E R T",
            keys: ["Q", "W", "E", "R", "T"],
            exercises: [
                "qwer qwer qwer qwer",
                "rewq rewq rewq rewq",
                "tree tree were were",
                "wet wet rew rew",
                "qwert qwert rewq rewq"
            ]
        ),
        Lesson(
            title: "Top Row - Right Hand",
            description: "Learn the top row keys: Y U I O P",
            keys: ["Y", "U", "I", "O", "P"],
            exercises: [
                "yuio yuio yuio yuio",
                "poiu poiu poiu poiu",
                "you you your your",
                "top top type type",
                "yuiop yuiop poiuy poiuy"
            ]
        ),
        Lesson(
            title: "Top Row - Complete",
            description: "Practice the complete top row with home row",
            keys: ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P", "A", "S", "D", "F", "G", "H", "J", "K", "L"],
            exercises: [
                "the quick red frog",
                "type your words right",
                "she likes to read",
                "we are quite happy",
                "they walked right past"
            ]
        ),

        // ============================================
        // SECTION 3: Bottom Row Lessons
        // ============================================
        Lesson(
            title: "Bottom Row - Left Hand",
            description: "Learn the bottom row keys: Z X C V B",
            keys: ["Z", "X", "C", "V", "B"],
            exercises: [
                "zxcv zxcv zxcv zxcv",
                "vcxz vcxz vcxz vcxz",
                "cave cave back back",
                "zebra zebra vex vex",
                "zxcvb zxcvb bvcxz bvcxz"
            ]
        ),
        Lesson(
            title: "Bottom Row - Right Hand",
            description: "Learn the bottom row keys: N M , . /",
            keys: ["N", "M", ",", ".", "/"],
            exercises: [
                "nm,. nm,. nm,. nm,.",
                ".,mn .,mn .,mn .,mn",
                "name name mine mine",
                "moon, moon. noon, noon.",
                "nm,./ nm,./ /.,mn /.,mn"
            ]
        ),
        Lesson(
            title: "Bottom Row - Complete",
            description: "Practice the complete bottom row",
            keys: ["Z", "X", "C", "V", "B", "N", "M", ",", ".", "/"],
            exercises: [
                "zxcvb nm,./ zxcvb nm,./",
                "boxing, amazing, blazing",
                "combine, examine, maximize",
                "crazy foxes jump very high.",
                "maximize your basic combos."
            ]
        ),

        // ============================================
        // SECTION 4: Number Row Lessons
        // ============================================
        Lesson(
            title: "Numbers - Left Hand",
            description: "Learn numbers 1-5 on the number row",
            keys: ["1", "2", "3", "4", "5"],
            exercises: [
                "1234 1234 1234 1234",
                "4321 4321 4321 4321",
                "12345 12345 54321 54321",
                "1 2 3 4 5 5 4 3 2 1",
                "11 22 33 44 55 12 23 34 45"
            ]
        ),
        Lesson(
            title: "Numbers - Right Hand",
            description: "Learn numbers 6-0 on the number row",
            keys: ["6", "7", "8", "9", "0"],
            exercises: [
                "6789 6789 6789 6789",
                "9876 9876 9876 9876",
                "67890 67890 09876 09876",
                "6 7 8 9 0 0 9 8 7 6",
                "66 77 88 99 00 67 78 89 90"
            ]
        ),
        Lesson(
            title: "Numbers - Complete",
            description: "Practice all numbers 1-0",
            keys: ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0"],
            exercises: [
                "1234567890 0987654321",
                "12 34 56 78 90 09 87 65 43 21",
                "100 200 300 400 500",
                "2024 was a great year",
                "call me at 555 123 4567"
            ]
        ),

        // ============================================
        // SECTION 5: Shift + Symbols Lessons
        // ============================================
        Lesson(
            title: "Shift - Capital Letters",
            description: "Practice typing capital letters with Shift",
            keys: Array("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"),
            exercises: [
                "Aa Bb Cc Dd Ee Ff Gg",
                "Hh Ii Jj Kk Ll Mm Nn",
                "Oo Pp Qq Rr Ss Tt Uu",
                "Vv Ww Xx Yy Zz",
                "Hello World Apple iPad"
            ]
        ),
        Lesson(
            title: "Symbols - Basic",
            description: "Learn common symbols: ! @ # $ %",
            keys: ["!", "@", "#", "$", "%", "1", "2", "3", "4", "5"],
            exercises: [
                "!@#$% !@#$% !@#$%",
                "1! 2@ 3# 4$ 5%",
                "email@test.com",
                "#hashtag @mention",
                "Price: $99.99 (50% off!)"
            ]
        ),
        Lesson(
            title: "Symbols - Advanced",
            description: "Learn more symbols: ^ & * ( )",
            keys: ["^", "&", "*", "(", ")", "6", "7", "8", "9", "0"],
            exercises: [
                "^&*() ^&*() ^&*()",
                "6^ 7& 8* 9( 0)",
                "(hello) (world)",
                "x^2 + y^2 = z^2",
                "Tom & Jerry (1940)"
            ]
        ),
        Lesson(
            title: "Brackets and Quotes",
            description: "Practice brackets and quotation marks",
            keys: ["[", "]", "{", "}", "'", "\"", ";", ":"],
            exercises: [
                "[] {} '' \"\"",
                "[array] {object}",
                "'single' \"double\"",
                "He said: \"Hello!\"",
                "array[0] = {key: 'value'};"
            ]
        ),
        Lesson(
            title: "Special Characters",
            description: "Practice special characters: - _ = + \\ |",
            keys: ["-", "_", "=", "+", "\\", "|", "`", "~"],
            exercises: [
                "-_=+ -_=+ -_=+",
                "\\| \\| \\| \\|",
                "file-name_v2",
                "a + b = c",
                "path\\to\\file | grep"
            ]
        ),

        // ============================================
        // SECTION 6: Combined Practice
        // ============================================
        Lesson(
            title: "All Rows Practice",
            description: "Practice all three letter rows together",
            keys: Array("QWERTYUIOPASDFGHJKL;ZXCVBNM,./"),
            exercises: [
                "the quick brown fox",
                "jumps over the lazy dog",
                "pack my box with five",
                "dozen liquor jugs.",
                "how vexingly quick daft zebras jump."
            ]
        ),
        Lesson(
            title: "Common Words",
            description: "Practice the most common English words",
            keys: Array("QWERTYUIOPASDFGHJKL;ZXCVBNM,./ "),
            exercises: [
                "the and for are but not",
                "you all can had her was",
                "one our out day get has",
                "him his how its may new",
                "now old see two way who"
            ]
        ),
        Lesson(
            title: "Sentences",
            description: "Type complete sentences with capitals and punctuation",
            keys: Array("QWERTYUIOPASDFGHJKLZXCVBNMqwertyuiopasdfghjklzxcvbnm,.?! "),
            exercises: [
                "She sells sea shells by the sea shore.",
                "The five boxing wizards jump quickly.",
                "How razorback jumping frogs can level six piqued gymnasts!",
                "Jinxed wizards pluck ivy from the big quilt.",
                "The job requires extra pluck and zeal from young wage earners."
            ]
        ),

        // ============================================
        // SECTION 7: Programming Practice
        // ============================================
        Lesson(
            title: "Programming - Variables",
            description: "Practice typing variable names and assignments",
            keys: Array("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_= "),
            exercises: [
                "let name = \"John\"",
                "var count = 0",
                "const MAX_SIZE = 100",
                "userName = firstName + lastName",
                "isValid = true"
            ]
        ),
        Lesson(
            title: "Programming - Functions",
            description: "Practice typing function syntax",
            keys: Array("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789(){}:; "),
            exercises: [
                "func hello() { }",
                "function add(a, b) { return a + b; }",
                "def calculate(x): return x * 2",
                "public void main() { }",
                "if (x > 0) { print(x); }"
            ]
        ),
        Lesson(
            title: "Programming - Arrays",
            description: "Practice typing array and object syntax",
            keys: Array("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789[]{}:,\"' "),
            exercises: [
                "[1, 2, 3, 4, 5]",
                "['apple', 'banana', 'cherry']",
                "{\"name\": \"John\", \"age\": 30}",
                "array[0] = 'first'",
                "dict['key'] = 'value'"
            ]
        ),

        // ============================================
        // SECTION 8: Speed Challenges
        // ============================================
        Lesson(
            title: "Speed Challenge - Easy",
            description: "Test your typing speed with simple text",
            keys: Array("QWERTYUIOPASDFGHJKLZXCVBNMqwertyuiopasdfghjklzxcvbnm,.! "),
            exercises: [
                "Practice makes perfect. The more you type, the faster you become.",
                "Touch typing is a skill that takes time to master.",
                "Keep your fingers on the home row.",
                "Speed will come naturally as you practice more.",
                "Believe in yourself and never give up!"
            ]
        ),
        Lesson(
            title: "Speed Challenge - Medium",
            description: "Test your speed with numbers and symbols",
            keys: Array("QWERTYUIOPASDFGHJKLZXCVBNMqwertyuiopasdfghjklzxcvbnm0123456789,.!?@#$% "),
            exercises: [
                "The year 2024 brought many changes to our world.",
                "Contact us at support@company.com for help!",
                "Use code SAVE20 to get 20% off your order.",
                "The meeting is scheduled for 3:30 PM today.",
                "Follow us @TouchType for tips and updates!"
            ]
        ),
        Lesson(
            title: "Speed Challenge - Hard",
            description: "Master all keys with complex text",
            keys: Array("QWERTYUIOPASDFGHJKLZXCVBNMqwertyuiopasdfghjklzxcvbnm0123456789!@#$%^&*()_+-=[]{}|;':\",./<>? "),
            exercises: [
                "const API_URL = \"https://api.example.com/v1\";",
                "if (user.age >= 18 && user.verified === true) { allow(); }",
                "SELECT * FROM users WHERE email LIKE '%@gmail.com';",
                "git commit -m \"Fix bug #123: null pointer exception\"",
                "export PATH=$PATH:/usr/local/bin && source ~/.bashrc"
            ]
        ),
    ]
}

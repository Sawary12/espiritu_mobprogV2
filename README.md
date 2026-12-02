# espiritu_mobprog

## Lab Activity 1: Discussion

**Laboratory Discussion:** Discuss how you integrate the Image to the `newsfeed_card.dart` and make it dynamic whether it has an image or not.

In addition, I have provided an optional postImage property of type String? in the NewsfeedCard widget constructor to display images in newsfeed_card.dart. In the Column of the Card, I am checking whether the postImage is not null and not empty before rendering the Image.asset() widget. This ensures that the layout changes according to the situation - If the post provides a valid path to the asset (Tony Stark’s post), the image will be displayed in the sized container, but if the postImage is null or empty (Steve Rogers’ post), the image will not be shown.

## Lab Activity 2: discussion

1. How did you manage to do the posts and notifications efficiently?

Instead of hardcoding each post and notification widget manually inside a static column or list, I separated the data from the user interface by storing post and notification entries inside structured lists (`List<Map<String, dynamic>>`). I then used `ListView.builder` for the Newsfeed and `ListView.separated` for the Notification Screen to dynamically render `NewsfeedCard` and `NotificationItem` widgets on demand. Using reusable custom widgets alongside list builders reduced repetitive code, improved scrolling performance, and made it easy to add, edit, or scale content across both screens.

2. How did you accomplish the enhancement? What challenges did you encounter and how did you address them?

- Dynamic Posts with Numbers, Dates, and Optional Placeholders (Enhancement 1)
  - How I did it: I enhanced NewsfeedCard to support numOfLikes, numOfComments, numOfShares as dynamic values, date as a required string parameter, and nullable image values (hasImage, postImage, and profileImage).
  - Challenge and solution: Posts that don’t have images or profile images can lead to appearance of blank spaces or broken images. It was fixed via shouldShowImage conditions that provide SizedBox.shrink(), errorBuilder for a wrong path, and use of Icon(Icons.person) inside CircleAvatar when the parameter is null.

- Dynamic AppBar Title, Extra Navigation Tabs, and Custom App Name (Enhancements 2, 3, & 4)
  - How I did it: I’ve renamed the application into ConnectHub, added extra BottomNavigationBarItem tabs (Home, Notifications, Friends, and Menu), and binded together AppBar title (_titles[_selectedIndex]), and PageView screens according to the selected tab index.
  - Challenge and solution: By adding four tabs the icons in the BottomNavigationBar become invisible by default, different widget constructors led to const compilation error in PageView. This problem was solved via type: BottomNavigationBarType.fixed and alignment of const constructors in HomeScreen and NotificationScreen.

- Custom Color Palette (Enhancement 5)
  - How I did it: I have updated the constant.dart file with cohesive deep plum and rose palette (fbPrimary, fbSecondary, fbDarkPrimary, fbLightPrimary, fbTextColorWhite) and used it in all header, icon, and unread notification highlights.
  - Challenge and solution: Use of transparency of the color (0.15) in unread notification in this case leads to syntax error in the form of fbLightPrimary(0.15). In order to fix the problem I’ve changed it into fbLightPrimary.withOpacity(0.15).

  ## Lab Activity 3: discussion

- **Custom Profile & Follower Stats:** Customized your profile header and the app bar's home screen title, as well as the custom follower and following statistics in `ProfileScreen`.
- **Flexibility for Images:** Supported local and remote image sources for all `NewsfeedCard` and `NotificationItem` types, with safe default images if an asset cannot be used.
- **Profile Tabs and Reusing `NewsfeedCard` Widget:** Implemented the **Posts** tab by reusing the `NewsfeedCard`, the **About** tab with personal information in `CustomInfo`, and the **Photos** tab using `GridView`. Each `GridView` is built to have two columns.
- **Dynamically Adjusted Tabbar Height & Scroll Adjustment:** Replaced the statically defined height in the `TabBarView` and adjusted the physics on the inner `GridView` so that the scroll reaches the end properly.
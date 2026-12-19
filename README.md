# Jaymee Aballe
# INF 247

## Laboratory Discussion

In this activity, I made Hallyuverse into a simple social media app. I keep the sample posts in one shared list. Each post has a name, text, date, like count, and image details. The feed and Notifications page use the same list, so I only need to enter the post information once. Posts can show a photo, a placeholder, or no image. When I tap a notification, the app opens Home and takes me to that post. Notifications show the post dates without the like counts. I added a Profile tab that contains my own posts, information about me, and the photos I uploaded.

One challenge was taking the user to the correct post because cards can have different heights. I gave each post a key so the app can find and scroll to it. I also gave the feed and Notifications page separate scroll controllers so their scrollbars work properly. I added a changing AppBar title, Home and Notifications navigation, the Hallyuverse app name, and a pink and cream color palette. I also added a Profile page with a cover photo, profile picture, follower and following counts, and Posts, About, and Photos tabs.

## Lab Activity 4: discussion

**Named routes vs. Navigation using MaterialApp (MaterialPageRoute).**
With named routes, I register every screen once in the `routes` map of `MaterialApp` (in my app: `/home`, `/newsfeed`, `/notifications` and `/profile`) and open a screen with `Navigator.pushNamed(context, '/profile')`. This keeps all screen names in one place and is good for screens that need no data. The downside is that a route name is just a String, so a typo is only found when the app runs, and values can only be sent through `arguments`, which the next screen has to read and cast itself.

With `Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(...)))`, I build the screen right where I need it and send the values straight into its constructor. Dart checks the types and the required fields while I am coding, so a missing value is caught immediately. I used this for the DetailScreen because it needs the user name, post content, date, likes and images of the exact post that was tapped (from a `PostCard` or a `CustomInformation` notification). The downside is that the navigation code is repeated in each widget that opens the screen.

**Default vs. named constructor, and passing values.**
A default constructor has the same name as the class, like `DetailScreen({required this.userName, ...})`. A named constructor adds a name after the class, like `DetailScreen.fromPost(...)`, so one class can be created in more than one way. I used the default constructor with named parameters: `required` for values that must be sent (`userName`, `postContent`, `date`) and default values for optional ones (`numOfLikes = 0`, `imageUrl = ''`, `profileImageUrl = ''`). The `this.` shortcut copies each value straight into the matching field. The caller passes the values when it creates the widget, for example `DetailScreen(userName: name, postContent: description, date: date, numOfLikes: numOfLikes)`. Because DetailScreen is a StatefulWidget, its State copies `widget.numOfLikes` into its own `numOfLikes` variable in `initState()` so the number can change when Like is pressed.

**Enhancements and challenges.**
`PostCard` is now clickable and opens the DetailScreen, and the notification (`CustomInformation`, formerly `Notification`) shows the profile image or a person icon when there is no image. The like count on the DetailScreen goes up each time the Like button is pressed. The images can be an asset path or a network link, with a fallback when the value is empty. My challenge was fitting the Lab 3 work into the required file structure: I removed the extra `models` and `data` folders and kept the sample posts inside the screens. Tapping a notification now opens the DetailScreen, so I removed the scroll-to-post feature from Lab 3.

## Hallyuverse 
It is a nook, a platform, and a space for fans and artists to communicate. As a Kpop fan myself, I want a platform where fans and artists come together as one.





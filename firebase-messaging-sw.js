importScripts('https://www.gstatic.com/firebasejs/10.13.2/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.13.2/firebase-messaging-compat.js');


// For Firebase JS SDK v7.20.0 and later, measurementId is optional
const firebaseConfig = {
  apiKey: "AIzaSyBP41H04jOLw_bkh6j6-uMJriJw2tWXXJ8",
  authDomain: "lensify-mukeshmajhi-com-np.firebaseapp.com",
  projectId: "lensify-mukeshmajhi-com-np",
  storageBucket: "lensify-mukeshmajhi-com-np.firebasestorage.app",
  messagingSenderId: "1074814384422",
  appId: "1:1074814384422:web:baab05e47c31de146c69e7",
  measurementId: "G-542MS2WY8R"
};

firebase.initializeApp(firebaseConfig);

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
    const title = payload.data?.title || payload.notification?.title || "Lensify Notification";

    const options = {
        body: payload.data?.body || payload.notification?.body || "You have a new notification.",
        icon: new URL('assets/favicon.svg', self.registration.scope).href,
        data: { link: payload.data?.link || new URL('notifications', self.registration.scope).href }
    };

    self.registration.showNotification(title, options);
});

self.addEventListener('notificationclick', (event) => {
    event.notification.close();

    event.waitUntil(
        clients.openWindow(event.notification.data.link)
    );
});

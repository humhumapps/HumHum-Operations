importScripts("https://www.gstatic.com/firebasejs/9.10.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/9.10.0/firebase-messaging-compat.js");

const response = await fetch("/Operators/Config/GetConfiguration");
const serverConfiguration = await response.json();

firebase.initializeApp({
    apiKey: serverConfiguration.ApiKey,
    authDomain: serverConfiguration.AuthDomain,
    projectId: serverConfiguration.ProjectId,
    storageBucket: serverConfiguration.StorageBucket,
    messagingSenderId: serverConfiguration.MessagingSenderId,
    appId: serverConfiguration.AppId,
    measurementId: serverConfiguration.MeasurementId
});
// Necessary to receive background messages:
const messaging = firebase.messaging();

// Optional:
messaging.onBackgroundMessage((m) => {
    console.log("onBackgroundMessage", m);
});
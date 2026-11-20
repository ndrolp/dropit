package dropit.ndrolp.tech

import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        // Reopened from Recents or restored after the process was killed:
        // Android hands back the home-screen widget tap that first launched
        // the app, which must not record a smoke a second time.
        val fromHistory = intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0
        if (savedInstanceState != null || fromHistory) {
            intent = Intent(intent).setAction(Intent.ACTION_MAIN).setData(null)
        }
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        // A widget tap that reopens a restored activity arrives here before
        // Dart listens for taps; keeping it as the current intent lets
        // HomeWidget.initiallyLaunchedFromHomeWidget still find it.
        setIntent(intent)
    }
}

package ai.litellm.remote

import android.app.Activity
import android.content.Context
import android.content.ContextWrapper
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.SideEffect
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalView
import androidx.core.view.WindowCompat
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

val Canvas = Color(0xFF0B0B0D)
val Surface = Color(0xFF161618)
val Raised = Color(0xFF1E1E22)
val Ink = Color(0xFFF4F4F5)
val Secondary = Color(0xFF8E8E98)
val Border = Color(0xFF2C2C32)
val Accent = Color(0xFF8B7CFF)
val Success = Color(0xFF4ADE80)
val Warning = Color(0xFFF2A65A)
private val Dot = Color(0xFF3A3A42)

val CardBorder = BorderStroke(1.dp, Border)

fun Modifier.moyaiCanvas(): Modifier = drawBehind { drawMoyai(this) }

private fun drawMoyai(scope: DrawScope) {
    with(scope) {
        drawRect(Canvas)
        val step = 18.dp.toPx()
        val radius = 0.7.dp.toPx()
        var y = step / 2f
        while (y < size.height) {
            var x = step / 2f
            while (x < size.width) {
                drawCircle(Dot, radius, Offset(x, y))
                x += step
            }
            y += step
        }
    }
}

@Composable fun moyaiFieldColors() = OutlinedTextFieldDefaults.colors(
    focusedTextColor = Ink,
    unfocusedTextColor = Ink,
    disabledTextColor = Secondary,
    focusedContainerColor = Surface,
    unfocusedContainerColor = Surface,
    disabledContainerColor = Surface.copy(alpha = 0.6f),
    focusedBorderColor = Accent,
    unfocusedBorderColor = Border,
    disabledBorderColor = Border.copy(alpha = 0.5f),
    focusedPlaceholderColor = Secondary,
    unfocusedPlaceholderColor = Secondary,
    focusedLabelColor = Accent,
    unfocusedLabelColor = Secondary,
    focusedLeadingIconColor = Secondary,
    unfocusedLeadingIconColor = Secondary,
    cursorColor = Accent,
)

@Composable fun moyaiOutlinedButtonColors(contentColor: Color = Ink) = ButtonDefaults.outlinedButtonColors(
    containerColor = Surface,
    contentColor = contentColor,
    disabledContainerColor = Surface.copy(alpha = 0.6f),
    disabledContentColor = Secondary,
)

@Composable fun RemoteTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = darkColorScheme(
            primary = Accent,
            background = Canvas,
            surface = Surface,
            surfaceVariant = Raised,
            surfaceContainerLowest = Canvas,
            surfaceContainerLow = Surface,
            surfaceContainer = Surface,
            surfaceContainerHigh = Raised,
            surfaceContainerHighest = Raised,
            secondaryContainer = Raised,
            onSecondaryContainer = Ink,
            surfaceTint = Color.Transparent,
            onPrimary = Color.White,
            onBackground = Ink,
            onSurface = Ink,
            onSurfaceVariant = Secondary,
            outline = Border,
            outlineVariant = Border,
        ),
    ) {
        CompositionLocalProvider(LocalContentColor provides Ink) {
            content()
        }
    }
    val view = LocalView.current
    if (!view.isInEditMode) {
        SideEffect {
            val window = view.context.findActivity()?.window ?: return@SideEffect
            WindowCompat.getInsetsController(window, view).apply {
                isAppearanceLightStatusBars = false
                isAppearanceLightNavigationBars = false
            }
        }
    }
}

private tailrec fun Context.findActivity(): Activity? = when (this) {
    is Activity -> this
    is ContextWrapper -> baseContext.findActivity()
    else -> null
}

@Composable fun TrainMark(size: Int = 34) {
    Box(
        Modifier.size(size.dp).background(Color.White, RoundedCornerShape(size.dp * 0.3f)),
        contentAlignment = Alignment.Center,
    ) {
        Image(
            painterResource(R.drawable.litellm_train),
            contentDescription = "LiteLLM",
            modifier = Modifier.fillMaxSize().padding(size.dp * 0.14f),
        )
    }
}

@Composable fun ErrorNotice(text: String) {
    val shape = RoundedCornerShape(12.dp)
    Text(text, color = Warning, fontSize = 12.sp, lineHeight = 18.sp,
        modifier = Modifier.fillMaxWidth().background(Warning.copy(alpha = 0.12f), shape)
            .border(1.dp, Warning.copy(alpha = 0.28f), shape).padding(14.dp))
}

@Composable fun OnlineBadge(online: Boolean) {
    Row(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalAlignment = Alignment.CenterVertically) {
        Box(Modifier.size(5.dp).background(if (online) Success else Secondary, RoundedCornerShape(3.dp)))
        Text(if (online) "Online" else "Offline", color = if (online) Success else Secondary, fontSize = 11.sp)
    }
}

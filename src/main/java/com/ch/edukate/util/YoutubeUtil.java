package com.ch.edukate.util;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class YoutubeUtil {
	private static final String YOUTUBE_REGEX =
            "^(?:https?:\\/\\/)?(?:www\\.)?"
          + "(?:youtube\\.com\\/(?:watch\\?v=|embed\\/)|youtu\\.be\\/)"
          + "([a-zA-Z0-9_-]{11})";

    private static final Pattern YOUTUBE_PATTERN =
            Pattern.compile(YOUTUBE_REGEX);

    // videoId 추출
    public static String extractVideoId(String url) {
        if (url == null) return null;

        Matcher matcher = YOUTUBE_PATTERN.matcher(url);
        if (matcher.find()) {
            return matcher.group(1);
        }
        return null;
    }

    // embed URL 반환
    public static String getEmbedUrl(String url) {
        String videoId = extractVideoId(url);
        if (videoId == null) return null;

        return "https://www.youtube.com/embed/" + videoId;
    }
}

<%@ page contentType="text/html;charset=UTF-8" %>
<link rel="stylesheet" href="js/music/player.css">

<div class="bgm-station">

  <!-- ① MP3 플레이어 -->
  <div class="mp3-player">
    <div class="mp3-screen">
      <div class="mp3-label">♪ NOW PLAYING</div>
      <marquee id="bgm-title" class="mp3-title" scrollamount="2">재생 중인 곡 없음</marquee>
      <div class="mp3-meta">
        <span id="bgm-channel">-</span>
        <span id="bgm-duration">0:00</span>
      </div>
    </div>
    <div class="mp3-controls">
      <button class="mp3-btn" onclick="playPrev()">⏮</button>
      <button class="mp3-btn mp3-play" id="bgm-toggle" onclick="togglePlay()">⏸</button>
      <button class="mp3-btn" onclick="playNext()">⏭</button>
      <span id="bgm-count" class="mp3-count"></span>
    </div>
  </div>

  <!-- ② 스마트폰 -->
  <div class="smartphone">
    <!-- 전면 카메라 -->
    <div class="phone-camera"></div>

    <!-- 화면: YouTube iframe -->
    <div class="phone-screen">
      <!-- YT IFrame API가 이 div를 iframe으로 교체 -->
      <div id="yt-player"></div>

      <!-- 유튜브 바로가기 링크 -->
      <a id="yt-link" href="#" target="_blank" class="phone-yt-link">
        ▶ YouTube에서 보기
      </a>
    </div>

    <!-- 홈버튼 -->
    <div class="phone-home"></div>
  </div>

</div>

<script src="https://www.youtube.com/iframe_api"></script>
<script src="js/music/player.js"></script>
<script src="js/music/router.js"></script>
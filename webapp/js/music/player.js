let player, playlist = [], currentIndex = 0;
let durationTimer = null;

function onYouTubeIframeAPIReady() {
    player = new YT.Player('yt-player', {
        width: '156',
        height: '88',
        playerVars: {
            controls: 0,
            mute: 1,
            modestbranding: 1,
            rel: 0
        },
        events: {
            onReady: () => {
                document.addEventListener('click', () => player.unMute(), { once: true });
            },
            onStateChange: (e) => {
                if (e.data === YT.PlayerState.PLAYING) startDurationTrack();
                if (e.data === YT.PlayerState.ENDED)   playNext();
            }
        }
    });
}

// 재생 시간 표시 타이머
function startDurationTrack() {
    clearInterval(durationTimer);
    durationTimer = setInterval(() => {
        if (!player || typeof player.getCurrentTime !== 'function') return;
        const cur = player.getCurrentTime();
        const dur = player.getDuration();
        document.getElementById('bgm-duration').textContent =
            `${formatTime(cur)} / ${formatTime(dur)}`;
    }, 1000);
}

function formatTime(sec) {
    if (!sec || isNaN(sec)) return '0:00';
    const m = Math.floor(sec / 60);
    const s = Math.floor(sec % 60).toString().padStart(2, '0');
    return `${m}:${s}`;
}

async function loadPlaylist(userId) {
    const res = await fetch(`/api/music/playlist/${userId}`);
    if (!res.ok) { stopBGM(); return; }
    const data = await res.json();
    playlist = data.songs;
    currentIndex = 0;
    playSong(0);
}

function playSong(index) {
    const song = playlist[index];
    player.loadVideoById(song.youtubeVideoId);

    // MP3 플레이어 정보 업데이트
    document.getElementById('bgm-title').textContent   = song.title;
    document.getElementById('bgm-channel').textContent = song.channel;
    document.getElementById('bgm-count').textContent   = `${index + 1}/${playlist.length}`;
    document.getElementById('bgm-duration').textContent = '0:00';

    // 유튜브 링크 업데이트
    document.getElementById('yt-link').href =
        `https://www.youtube.com/watch?v=${song.youtubeVideoId}`;
}

function playNext() {
    currentIndex = (currentIndex + 1) % playlist.length;
    playSong(currentIndex);
}
function playPrev() {
    currentIndex = (currentIndex - 1 + playlist.length) % playlist.length;
    playSong(currentIndex);
}
function togglePlay() {
    const state = player.getPlayerState();
    if (state === YT.PlayerState.PLAYING) {
        player.pauseVideo();
        document.getElementById('bgm-toggle').textContent = '▶';
    } else {
        player.playVideo();
        document.getElementById('bgm-toggle').textContent = '⏸';
    }
}
function stopBGM() {
    clearInterval(durationTimer);
    player?.stopVideo();
    document.getElementById('bgm-title').textContent   = '재생 중인 곡 없음';
    document.getElementById('bgm-channel').textContent = '-';
    document.getElementById('bgm-duration').textContent = '0:00';
    document.getElementById('yt-link').href = '#';
}
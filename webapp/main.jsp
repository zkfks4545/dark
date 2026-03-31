<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>${profileUser.nickname}의 미니홈피</title>
    <style>
        @import url("https://fonts.googleapis.com/css2?family=Nanum+Pen+Script&family=Gaegu:wght@300;400;700&display=swap");

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: "Gaegu", cursive;
            min-height: 100vh;
            overflow: hidden;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #f3e5dc;
            background-image:
                    repeating-linear-gradient(90deg,
                    rgba(160,130,100,0.03) 0px, rgba(160,130,100,0.03) 1px,
                    transparent 1px, transparent 40px),
                    radial-gradient(circle at 70% 30%, rgba(210,180,140,0.15) 0%, transparent 60%),
                    radial-gradient(circle at 20% 80%, rgba(210,180,140,0.10) 0%, transparent 50%),
                    linear-gradient(180deg, #f3e5dc 0%, #e2d2c2 100%);
            position: relative;
        }

        body::after {
            content: "";
            position: absolute;
            inset: 0;
            background: url("data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAQAAAAECAYAAACp8Z5+AAAAIklEQVQIW2NkQAKrVq36z8gAFWNjY2MoBFFGjAz8D54AAN19EAtD/E1pAAAAAElFTkSuQmCC") repeat;
            opacity: 0.3;
            pointer-events: none;
        }

        .desk-wrapper { width: 95%; height: 92vh; position: relative; z-index: 2; }

        .desk-surface {
            width: 100%; height: 100%;
            background-color: #fdf6ec;
            background-image:
                    repeating-linear-gradient(88deg,
                    transparent 0px, transparent 40px,
                    rgba(160,130,100,0.04) 40px, rgba(160,130,100,0.04) 42px),
                    linear-gradient(180deg, #fdf6ec 0%, #f4e8d9 100%);
            border-radius: 15px 15px 0 0;
            border: 4px solid #e8d5bf;
            border-bottom: none;
            box-shadow: 0 -10px 30px rgba(180,150,120,0.15), inset 0 0 50px rgba(255,255,255,0.6);
            padding: 40px 50px;
            display: flex;
            gap: 25px;
            align-items: flex-start;
            position: relative;
        }

        .desk-front {
            width: 100%; height: 30px;
            background: linear-gradient(180deg, #e8d5bf 0%, #cfbca2 100%);
            border: 4px solid #bba68e; border-top: none;
            border-radius: 0 0 15px 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.07);
            position: absolute; bottom: -30px; left: 0;
        }

        /* 왼쪽 */
        .left-col { width: 220px; flex-shrink: 0; display: flex; flex-direction: column; gap: 20px; height: 100%; }

        .profile-card {
            background: #fffdfa; padding: 15px 15px 25px;
            border-radius: 10px; border: 1px solid #eee0d0;
            box-shadow: 3px 4px 12px rgba(120,100,80,0.08), inset 0 0 20px rgba(255,255,255,1);
            transform: rotate(-1.5deg); position: relative; margin-bottom: 20px;
        }

        .profile-card::before {
            content: ""; position: absolute; top: -12px; left: 50%;
            transform: translateX(-50%) rotate(2deg);
            width: 60px; height: 20px;
            background: rgba(100,210,190,0.7); border: 1px solid rgba(80,180,160,0.4);
            border-radius: 2px; backdrop-filter: blur(1px);
        }

        .profile-photo {
            width: 100%; aspect-ratio: 1; background: #f0fbf8;
            border-radius: 5px; border: 1px solid #d8eee6;
            display: flex; align-items: center; justify-content: center;
            font-size: 70px; margin-bottom: 12px;
        }

        .profile-name {
            font-family: "Nanum Pen Script", cursive; font-size: 26px;
            color: #7a6b5c; text-align: center; margin-bottom: 5px; position: relative;
        }

        .profile-name::after {
            content: ""; position: absolute; bottom: 2px; left: 20%;
            width: 60%; height: 2px; background: rgba(240,160,160,0.7);
        }

        .profile-mood { font-size: 13px; color: #9a8b7a; text-align: center; line-height: 1.6; }

        .menu-card {
            background: #fffef5; padding: 10px; border-radius: 8px;
            border: 1px solid #efead0; box-shadow: 2px 3px 8px rgba(100,90,70,0.05);
            transform: rotate(1deg);
        }

        .menu-list { display: flex; flex-direction: column; gap: 2px; }

        .menu-item {
            display: flex; align-items: center; gap: 10px;
            padding: 8px 10px; color: #8a7b6a; cursor: pointer;
            border-radius: 4px; transition: all 0.2s;
            font-family: "Nanum Pen Script", cursive; font-size: 19px;
        }

        .menu-item:hover { background: rgba(240,160,160,0.2); }
        .menu-item.active { background: rgba(240,160,160,0.4); color: #5a4b3a; font-weight: bold; }

        .pencil-jar-wrap {
            margin-top: auto; margin-left: 15px; margin-bottom: 20px;
            transform: rotate(-3deg); cursor: pointer; position: relative; z-index: 10;
        }

        .jar {
            width: 80px; height: 100px;
            background: rgba(255,255,255,0.4); border: 2px solid rgba(255,255,255,0.7);
            border-radius: 10px 10px 15px 15px; backdrop-filter: blur(2px);
            position: relative; overflow: hidden;
        }

        .jar::after {
            content: ""; position: absolute; bottom: 0; left: 0;
            width: 100%; height: 35px; background: rgba(130,190,230,0.5);
        }

        .tools-out {
            position: absolute; top: -45px; left: 15px;
            display: flex; gap: 5px; z-index: -1;
        }

        .tool { width: 8px; height: 60px; border-radius: 2px 2px 0 0; position: relative; }

        .tool::after {
            content: ""; position: absolute; top: -6px; left: -1px;
            width: 10px; height: 6px; background: #555; border-radius: 50% 50% 0 0;
        }

        .pencil1 { background: #ee99aa; height: 75px; transform: translateY(-5px); }
        .pencil2 { background: #77ddbb; height: 65px; transform: translateY(5px); }
        .pencil3 { background: #a099ee; height: 70px; }
        .jar-label { text-align: center; font-size: 16px; color: #9a8a7a; margin-top: 8px; font-family: "Nanum Pen Script", cursive; }

        /* 공책 */
        .notebook {
            flex: 1; height: 100%; position: relative; min-height: 500px;
            background: #fbfaff; border-radius: 10px;
            box-shadow: 5px 8px 25px rgba(100,80,110,0.1);
            border: 2px solid #eae5f5;
            display: flex; flex-direction: column; overflow: hidden;
        }

        .notebook::before {
            content: ""; position: absolute; left: 40px; top: 0; bottom: 0;
            width: 2px; background: linear-gradient(90deg, #eae5f5, #fff); z-index: 1;
        }

        .notebook-header {
            background: linear-gradient(135deg, #fceae8 0%, #f7cfcd 100%);
            padding: 15px 20px 15px 60px; border-bottom: 2px solid #f2c0bd;
            display: flex; justify-content: space-between; align-items: center;
        }

        .notebook-header h2 { font-family: "Nanum Pen Script", cursive; font-size: 24px; color: #8a7a78; }
        .visitor { font-size: 12px; color: #aaa09a; background: rgba(255,255,255,0.6); padding: 4px 10px; border-radius: 20px; }

        .nb-tabs {
            display: flex; gap: 5px; padding: 10px 15px 0 60px;
            background: #fdfcf8; border-bottom: 1px solid #eee;
        }

        .nb-tab {
            padding: 6px 15px; background: #f3f0e8;
            border: 1px solid #e0ddd0; border-bottom: none;
            border-radius: 8px 8px 0 0; cursor: pointer; color: #9a8a7a;
            font-family: "Nanum Pen Script", cursive; font-size: 18px;
        }

        .nb-tab.active { background: #fdfcf8; color: #6a5a4a; font-weight: bold; position: relative; top: 1px; }

        .nb-body {
            flex: 1; padding: 20px 20px 20px 60px; background: #fdfcf8;
            background-image: repeating-linear-gradient(180deg,
            transparent 0px, transparent 27px,
            rgba(100,100,100,0.02) 27px, rgba(100,100,100,0.02) 28px);
            position: relative; overflow-y: auto;
        }

        .write-row {
            display: flex; gap: 10px; margin-bottom: 20px; padding: 15px;
            background: #fff; border-radius: 8px; border: 1px solid #eee0d0;
        }

        .write-input {
            flex: 1; background: transparent; border: none;
            border-bottom: 2px solid #f7cfcd; padding: 8px 5px;
            font-family: "Gaegu", cursive; font-size: 14px; color: #5a4a3a; outline: none;
        }

        .write-btn {
            padding: 8px 18px;
            background: linear-gradient(135deg, #fceae8 0%, #f7cfcd 100%);
            color: #8a7a78; border: 1px solid #f2c0bd; border-radius: 20px;
            font-family: "Gaegu", cursive; font-size: 13px; cursor: pointer; font-weight: bold;
        }

        .posts { display: flex; flex-direction: column; gap: 15px; }

        .post-item { padding: 15px; background: #fff; border-radius: 8px; border: 1px solid #f0eee5; }

        .post-header {
            display: flex; justify-content: space-between; margin-bottom: 8px;
            font-family: "Nanum Pen Script", cursive;
            border-bottom: 1px dashed #eee; padding-bottom: 5px;
        }

        .post-user { font-size: 18px; color: #f2a0a0; font-weight: bold; }
        .post-date { font-size: 14px; color: #c0b0a0; }
        .post-text { font-size: 14px; color: #5a4a3a; line-height: 1.7; }

        /* 오른쪽 */
        .right-col {
            width: 200px; height: 100%; flex-shrink: 0;
            display: flex; flex-direction: column; gap: 20px; position: relative;
        }

        /* ── MP3 플레이어 (BGM 연결) ── */
        .mp3 {
            width: 100%; background: #fff; border-radius: 15px; padding: 15px;
            box-shadow: 3px 5px 15px rgba(100,90,80,0.05);
            border: 1px solid #eee0d0; transform: rotate(1.5deg);
        }

        .mp3-screen {
            background: #f0eee8; border-radius: 10px; padding: 10px;
            margin-bottom: 15px; border: 1px solid #e0ddd0;
        }

        .mp3-marquee {
            width: 100%; overflow: hidden; white-space: nowrap;
            border-bottom: 1px solid #e0ddd0; padding-bottom: 3px; margin-bottom: 5px;
        }

        .mp3-title-inner {
            display: inline-block; font-size: 12px; color: #8a7b6a;
            font-family: monospace; animation: marquee 15s linear infinite;
        }

        @keyframes marquee {
            0%   { transform: translateX(100%); }
            100% { transform: translateX(-100%); }
        }

        .mp3-controls-row { display: flex; justify-content: space-between; align-items: center; }
        .mp3-time { font-size: 10px; color: #aaa09a; font-family: monospace; }
        .mp3-bar-mini { width: 60px; height: 3px; background: #e0ddd0; border-radius: 2px; }
        .mp3-fill-mini { height: 100%; background: #ee99aa; width: 35%; transition: width 0.5s; }

        .mp3-buttons { display: grid; grid-template-columns: repeat(3, 1fr); gap: 8px; }

        .mp3-btn {
            background: #f8f6f0; border: 1px solid #e0ddd0; border-radius: 8px;
            height: 35px; display: flex; align-items: center; justify-content: center;
            color: #aaa09a; font-size: 12px; cursor: pointer;
        }

        .mp3-btn.play {
            grid-column: 2; background: #ee99aa; color: white;
            border-color: #ee99aa; font-size: 16px;
        }

        /* 포스트잇 */
        .postit {
            margin-top: auto; margin-bottom: 10px; align-self: flex-end;
            width: 140px; background: #fffdbd; padding: 15px;
            box-shadow: 3px 5px 10px rgba(100,90,50,0.1);
            transform: rotate(4deg); z-index: 20;
            font-family: "Nanum Pen Script", cursive; font-size: 16px;
            color: #6a5a3a; line-height: 1.5; border-radius: 2px; position: relative;
        }

        .postit::after {
            content: ""; position: absolute; bottom: 0; right: 0;
            width: 20px; height: 20px;
            background: linear-gradient(135deg, transparent 50%, rgba(0,0,0,0.05) 50%);
        }
    </style>
</head>
<body>

<div class="desk-wrapper">
    <div class="desk-surface">

        <%-- ══════════════════════════════
             왼쪽: 프로필 + 메뉴 + 색연필통
        ══════════════════════════════ --%>
        <div class="left-col">
            <div class="profile">

                <div class="profile-card">
                    <div class="profile-photo">
                        <%-- 프로필 이미지: 없으면 이모지 기본값 --%>
                        <c:choose>
                            <c:when test="${not empty profileUser.profileImg}">
                                <img src="${profileUser.profileImg}" alt="프로필" style="width:100%;height:100%;object-fit:cover;border-radius:5px;"/>
                            </c:when>
                            <c:otherwise>🌬️</c:otherwise>
                        </c:choose>
                    </div>
                    <div class="profile-name">${profileUser.nickname}</div>
                    <div class="profile-mood">
                        ${profileUser.statusMsg}<br/>
                        <span style="font-size:11px;color:#c0b0a0">since ${profileUser.sinceYear}</span>
                    </div>
                </div>

                <div class="menu-card">
                    <div class="menu-list">
                        <div class="menu-item active" data-route
                             onclick="navigateTo('/home/${profileUser.id}')">홈</div>
                        <div class="menu-item" data-route
                             onclick="navigateTo('/diary/${profileUser.id}')">다이어리</div>
                        <div class="menu-item" data-route
                             onclick="navigateTo('/photo/${profileUser.id}')">사진첩</div>
                        <div class="menu-item" data-route
                             onclick="navigateTo('/guestbook/${profileUser.id}')">방명록</div>
                        <%-- 꾸미기는 본인 페이지에서만 노출 --%>
                        <c:if test="${sessionScope.loginUser.id == profileUser.id}">
                            <div class="menu-item"
                                 onclick="navigateTo('/setting/${profileUser.id}')">꾸미기</div>
                        </c:if>
                    </div>
                </div>

            </div>

            <div class="pencil-jar-wrap">
                <div class="tools-out">
                    <div class="tool pencil1"></div>
                    <div class="tool pencil2"></div>
                    <div class="tool pencil3"></div>
                </div>
                <div class="jar"></div>
                <div class="jar-label">꾸미기</div>
            </div>
        </div>

        <%-- ══════════════════════════════
             가운데: 공책 (메인 콘텐츠)
        ══════════════════════════════ --%>
        <div class="notebook">
            <div class="notebook-header">
                <h2>📖 ${profileUser.nickname}의 소소한 일상</h2>
                <div class="visitor">
                    Today ${visitCount} | Total ${totalVisitCount}
                </div>
            </div>

            <div class="nb-tabs">
                <div class="nb-tab active">홈</div>
                <div class="nb-tab">다이어리</div>
                <div class="nb-tab">사진첩</div>
                <div class="nb-tab">방명록</div>
                <div class="nb-tab">기록</div>
            </div>

            <div class="nb-body">

                <%-- 글 작성 (로그인한 본인만) --%>
                <c:if test="${sessionScope.loginUser.id == profileUser.id}">
                    <div class="write-row">
                        <input class="write-input" id="postInput"
                               placeholder="지금 기분은 어때요? ✏️"/>
                        <button class="write-btn" onclick="submitPost()">기록</button>
                    </div>
                </c:if>

                <%-- 게시글 목록 --%>
                <div class="posts">
                    <c:choose>
                        <c:when test="${not empty postList}">
                            <c:forEach var="post" items="${postList}">
                                <div class="post-item">
                                    <div class="post-header">
                                        <span class="post-user">${post.authorNickname}</span>
                                        <span class="post-date">${post.createdAt}</span>
                                    </div>
                                    <div class="post-text">${post.content}</div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="post-item">
                                <div class="post-text" style="color:#bbb;text-align:center;">
                                    아직 게시글이 없어요 ✏️
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div>
        </div>

        <%-- ══════════════════════════════
             오른쪽: MP3 플레이어 (BGM) + 포스트잇
        ══════════════════════════════ --%>
        <div class="right-col">

            <%-- ★ BGM MP3 플레이어 --%>
            <div class="mp3">
                <div class="mp3-screen">
                    <div class="mp3-marquee">
                        <span class="mp3-title-inner" id="bgm-title">♪ 재생 중인 곡 없음</span>
                    </div>
                    <div class="mp3-controls-row">
                        <div class="mp3-time" id="bgm-current">0:00</div>
                        <div class="mp3-bar-mini">
                            <div class="mp3-fill-mini" id="bgm-progress-bar"></div>
                        </div>
                        <div class="mp3-time" id="bgm-duration">0:00</div>
                    </div>
                </div>
                <div class="mp3-buttons">
                    <div class="mp3-btn" onclick="playPrev()">◀◀</div>
                    <div class="mp3-btn play" id="bgm-toggle" onclick="togglePlay()">⏸</div>
                    <div class="mp3-btn" onclick="playNext()">▶▶</div>
                </div>
            </div>

            <%-- 포스트잇 --%>
            <div class="postit">
                <c:choose>
                    <c:when test="${not empty profileUser.postitMsg}">
                        ${profileUser.postitMsg}
                    </c:when>
                    <c:otherwise>
                        오늘도<br/>몽글몽글한<br/>하루 보내장🌤
                    </c:otherwise>
                </c:choose>
                <br/>
                <span style="font-size:12px;color:#8a8030">— ${today}</span>
            </div>

        </div>
    </div>
    <div class="desk-front"></div>
</div>

<%-- ══════════════════════════════
     BGM 플레이어 스크립트
══════════════════════════════ --%>

<%-- 숨겨진 YouTube IFrame --%>
<div id="yt-player" style="display:none;"></div>

<script src="https://www.youtube.com/iframe_api"></script>
<script src="${pageContext.request.contextPath}/js/music/player.js"></script>
<script src="${pageContext.request.contextPath}/js/music/router.js"></script>

<script>
    // 페이지 진입 시 이 프로필 유저의 BGM 로드
    document.addEventListener("DOMContentLoaded", function () {
        loadPlaylist(${profileUser.id});
    });

    // 게시글 작성
    function submitPost() {
        const content = document.getElementById("postInput").value.trim();
        if (!content) return;
        fetch("/api/post", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                userId: ${sessionScope.loginUser.id},
                content: content
            })
        }).then(() => location.reload());
    }
</script>

</body>
</html>
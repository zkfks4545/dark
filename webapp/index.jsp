<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>MiniHome</title>
    <link rel="stylesheet" href="index.css">
</head>
<%@ include file="js/music/bgmPlayer.jsp" %>
<body>

<div class="wrapper">
    <span onclick="location.href='/main'">
        <button>main</button>
    </span>

    <div class="topbar">
        TODAY 12 | TOTAL 3456
    </div>

    <div class="container">

        <!-- 왼쪽 -->
        <div class="left">

            <div class="profile-img">
                😺
            </div>

            <div class="username">
                DongMin
            </div>

            <div class="status">
                오늘도 좋은 하루
            </div>

            <div class="menu">
                <div>🏠 미니홈피</div>
                <div>📓 다이어리</div>
                <div>📸 사진첩</div>
                <div>💬 방명록</div>
                <div>👥 일촌</div>
            </div>

        </div>

        <!-- 오른쪽 -->
        <div class="right">

            <div class="tabs">
                <div class="tab">홈</div>
                <div class="tab">다이어리</div>
                <div class="tab">사진첩</div>
                <div class="tab">방명록</div>
            </div>

            <div class="write-box">
                <input placeholder="오늘의 한마디">
                <button>작성</button>
            </div>

            <div class="post">
                <div class="post-user">DongMin</div>
                <div class="post-date">2026.03.30</div>
                <div class="post-text">
                    싸이월드 스타일 미니홈피 만들어보는 중이다 ☁
                </div>
            </div>

        </div>

    </div>

</div>

</body>
</html>
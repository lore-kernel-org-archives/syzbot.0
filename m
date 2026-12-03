Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334878;
	b=JKGPGpH9TwA8aLybYzOhgr+AMuh+OdQscKxQHpPpwtBV/tR6sg4fe3dSJLqCGSo6m/1w
	 zelWFVnkJumZz7rpJYdpcSd+hgVOhMfh/JGEx5bgaX6z+r2mrVz1qpdUpLwHqgCWXniF1
	 9JEZj5R3SX3ZhDwvDfuQxkMQ6YGO8r6QqIk+kUXKFA+HujbBRhlhMzpxvv4GN/JHoSjYH
	 +adQ1YQPcqe7njcsmOZy3KnfwayWkH2hRmvS5mMicbEmOrWcnB57OBTb7ilnny70mzN79
	 JzaRqaxzwuFhBZherPcI8LVJkZZp0IwXcpMu2zAfEuyn43TtFM3Gii99tPeBIWBPlyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7RKfEgmVCAhcJm0h/lx/MzLr3wvucMsYBvXf2lIP2rA=;
	b=WMbbiz0GJNCcMkvCf6Nwi9d+ka4uE1GBUVj9JqQIIXCEPKBUnEMnwPSG/Fj/3WLO/prh
	 5IJC6qlivCk0lI1QHV8J9rn9+GHmLKxzFLqyJcYnk2rnYLybABNvS6TKi3EQCNKH+f7+4
	 S34zkVYV22dbjDN4J4R4ghcP/A9vPsd9AzaSEQldkociqqvBXdjL/+eqt/E+NYqgfbmhS
	 YFvTYefKZRG0WSCfy2oV01eUDPFcSpE+2+XLjA1UGVCft7qplcfecj7a9cFLVJqMy+ZuX
	 F9RGYw5JmEhOgkEmBMRsfDQGvGVo7H8zIulHhhlC/7yjAvZyIpP0E5XH1ypoOeu+uyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEgXURd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AEB606A333
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 21:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEgXURd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573691F00931
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 21:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334878;
	bh=7RKfEgmVCAhcJm0h/lx/MzLr3wvucMsYBvXf2lIP2rA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dEgXURd7lhgsHpa8JGkGrFg4g5uVMREULDtqPuF9bd/zZJkJk406oO4ZozewOlnLi
	 BLCpDuLFia5f8OMZgn34lykyAxC/V3d8JJtNwk90hXqpo6213zJtIl2pKjFYGVlIF/
	 Dsd3Q7/wZw/yZACDzXeWVjEUXN+jrgVbsWAephbQMU8sdDW4hVc/9v7OoiYBnxVe13
	 rJZJ+BG9/0BdCLItIVRgc37Zyx/Z4lddsFeQ3UzMZsCo797XqWcgpx3YCdkWhcOHQI
	 2fCv9V7iQSu+YTeYG+TEIHqCs/Uy1si8spYDsiO0fkobAHeuoXbohEpjX6oJeOC7hX
	 unoGJ+Z9lAEbg==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c513a854320so1214466b.0
        for <syzbot@lists.linux.dev>; Thu, 03 Dec 2026 13:54:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE4zp4X1nv0tjb+dz6Jyiskse7DfQcipXEWrFKXye+PvNweTaHt1/N1bezASNgTavAINDPSML4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/hvKCK9gcP0K/qOOdD00VOr0rMduuRtHFju1tuhYyXQgwXCo8s
	Ae3J8JIDOMDB7drO/KrJqaUBN6IckVZ4sGyo13xtsuEKFGMDAU9FJX1hoQwhuiw11zhmVDr0/T6
	7/Q8GFzWf6j2HqjNvws2V6h/h7cJ7oo4=
X-Received: by 2002:a17:906:115a:b0:c1f:983f:d8a with SMTP id
 a640c23a62f3a-c513a89ec1emr2754941466b.24.1796334877048; Thu, 03 Dec 2026
 13:54:37 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127031053.3695758-1-zhanxusheng1024@gmail.com> <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
In-Reply-To: <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 06:54:24 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
X-Gm-Features: Aa3M54pWaABbIcru-CJsSIltA7dIu6-EanUuWTzQNj2Iftft0EyLPEuU_bO23-Y
Message-ID: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
Subject: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
To: syzbot ci <syzbot+ci21b2d842c5457359@syzkaller.appspotmail.com>
Cc: ernest.borowski.git@proton.me, hyc.lee@gmail.com, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, zhanxusheng1024@gmail.com, zhanxusheng@xiaomi.com, 
	syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

#syz test: https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git
ntfs-next

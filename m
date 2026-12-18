Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598100;
	b=JpjDUwRtyfzcu6K9Rv0RiIEhITYxhC00D6ReIIhNGcO6N1ntFIlvuK6KS9oD9+vwuc17
	 Wpo5ZFsT+Y5QZha53cHQ0j0/NepVYy9xHn3VI90C/gYw8gv10JUiy2lCvM3MXt1VD3Wsx
	 1sDJ2S+cWxGp+DILnVqJCymlu9i7SwSQcJnJhAGWQeFeagsUcUjHp4GQfr33DT5KYKs6e
	 r2nO5hGXhgQvRP9dniIQ8yScfdDBD6KtUOPNCCIyRzeIhLJwm8ehZsJXmv1jzQBNYsx7e
	 h5cJ1TBsrdYc7e0el1PXZ16J3KuD6X0n4xmpsUPR00YQIAb57xgQ0gwYTDX+Y2KXEPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598100;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=DCJbJrUcYiCX6mDaunUkcrDRPCXTxQwW9J0U/8vkll8pY2YlmDYN9Gsb48bg6v79ahPX
	 C5d07jXSND+kB+XBl7wCDJeiMb3FdNl+57kXJ4uL+6y/GgDsvN+nFbQeoWhWX9UTl2ZVm
	 0tSP9ZnPfOdCuOmFVWZVF79CcxRxT6GvqFsR5TB//YaXVKI7m7QgQVXDPnGa3IHL2CEsE
	 r3X6LPuSfniwNWKS7i3MsddVv7B267Oc0Xp2D10U/FhytQAK+G4pRwhCbrdeuBSVBBQwl
	 vFcVqcNHx38yLDbUd38d7Q9mEWKBR6pkJ57Is2LB68YPpTnmuS7xLP+vxya2wR/Jtxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE904606A6A4
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 12:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE904606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804260511fso2350568b6e.1
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 04:48:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598099; x=1798202899;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=ZAUbpl2643e+W1nddDOEurFI50MQcuZVo2p0NFfuZl85b1MjNRQ/gy25PfuCCzoyMU
         44PkbiwqzHx6XX60fvVuOT/Ks7oRASHMACxV4MK5O2u3i+86bKoFrU8g6SSEsRfZUnBr
         XfftrmNjOOrYpzqAP7Yl10IveBaj9Cgh0hoEfQxPQtwLbW3EbjUrw4OAfOq+Low9Cscl
         800IictdQVQTLyvsjcPC4FWTm6AZFIl19LYzT1ydgVsERVG5rVEaZs7b+E/uUX18DpNS
         SKAzY8vuXbJ3dxvzIssTME11mzjzvXXTmDKpIAIGwLoAkh9Uq0DPv201OSjtkEIxbB0m
         bbAQ==
X-Forwarded-Encrypted: i=1; AL+hErE/9B0vp62jzvOzaBwKm3D4vMJxICzO4KlmstAqbNYHalNsCUoyBtlv6pMLPiSJDEj0SB1keoE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFq6ACM0K2w6thxui4R82DmV620MGYD44Pi+0+GYUAIsds7bSB0
	sgty47dH37+0p9V3J2POJC90+E9QVpQUq4My1gsxuJ06exrTHeXnK3zv+po2yqe/3PHzEDHzx/b
	U2YyGJIOAWkkEGxp1UByGdRWtWKYrIaBedOLp0F95DKDu1rpDFqVPqADZhyI=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:190a:b0:571:846e:6f09 with SMTP id
 5614622812f47-58272861275mr3808671b6e.10.1797598098877; Fri, 18 Dec 2026
 04:48:18 -0800 (PST)
Date: Fri, 18 Dec 2026 04:48:18 -0800
In-Reply-To: <6b22f8ea.24c498d1.e8363.0001.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b252b92.aecb4db3.1d7cd8.0002.GAE@google.com>
Subject: Re: [moderation] WARNING in btrfs_symlink
From: syzbot <syzbot+78ace53764f833cb2f8e@syzkaller.appspotmail.com>
To: syzbot@kernel.org, syzbot@lists.linux.dev, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.

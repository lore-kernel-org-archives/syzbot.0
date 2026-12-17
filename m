Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548600;
	b=n3tRj9ZvLjdiL0S20m5GU3M1KkvCFHWPeMDt1JAEwcOpe5MaMeai4QI3sUMdKSD4FFlA
	 zmSsgVJvnLNBK+5j21hVelNfvFpI65msoTDUslYOL1F2ZLZNLn5cp/OERX2DNT+SegzE1
	 ylo7PmtaInWccpTwEXB7o4uQBYJaGzkS/nQuhxfsCsCHsFuk/p71/Tq7zzUhrJdLPulqX
	 zGpE/vrQpjdKnHvVcKbBhapyYBydEDpcsRxE+u01Ze7z9pLkXYLv9mWWp3OScFlI1A2np
	 FKAC+QAMJEWDczbS2AxxOudtnvT12Yiv3Vl4StZGYolP82EzjlZxhhhpQI1K/ZEc16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548600;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=Clysxg8jobU9LiBuqmNUnmY9kXWMfEXSJ49nIVTdZ3aRw8dvdSfEV/upOA89gm2+0+i3
	 hK0ETxsCwS3U+OjiuSFTQqo87HIix/nP8wQQUp6WHwrry4/ESRUEIlyAJrGyVtomugSbx
	 rDoxzdkoRPZoD7Y3gCyWh5heU5LI6GSYE/bNlaDRaobk4syA7jgNKZ7c0FDJAgSuFM/sl
	 fyFY+6GbB3gURdyN3kzGlR5WuV+GmByzEvpV8RP7F7qs7hUaXXHy1PjURATxyC+dvMAFJ
	 J7BLPu3BIzgbfD9QapC8uhyR4jP/zjysDxOiSGHMyphe1rCOkplIGZUHal6V/TjTNrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53B4606A31D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 23:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-55bf11583d9so32924b6e.1
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 15:03:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548599; x=1798153399;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=1yhRMiTzwp7YM/i/HuyqMWgkAUAYS3vFTHyHBLBoYnab/e6H9eTYIZKK/5CwLCahwq
         d2uvo4l8xiy9E4ZyuV+LgPxmCR3omtbz+NKTfdZtGj1G5r8D+90uUoN+yl1dGOxdsqyw
         1dYglYBQWuVSeSRlskmmR/YMSUOISCzUUo+g/V/SUyiVlaaJ0ddQZYD+8LUQA0PE9fzA
         RpudgM+436D50Z3BzSaeITqMOUWav2VjE+YA2Fm3bYx5QwVMW/NV7u/wDrJ1+MQcGm6n
         YN1OwQ4+BBeHP5dJGD2iWfgtm0s4nqDIIps43SZyV5PTP8DxH/WzmhlMDmApfP9ehHyK
         LzvQ==
X-Forwarded-Encrypted: i=1; AL+hErGMHjrFm8iTWuZ8vJ8LRp5KKFd8kS1d069VX4sOIXEOqzJKPDZDHfxzJ+MfF8nP+a/B6x7GJ/U=@lists.linux.dev
X-Gm-Message-State: AB4q+uE9PiZUQYsFVlYs0RmUYK8UAhs8V+UlVStPdbcO2pO1n6e4cLD/
	pHqF0ccdwTEZP3InBk0GguCvQZ+uM/Ys2777dyYWDOIr83MJkEYTHbs+AWtl0/1S4TXhVbDZqXs
	kvwoBJT412NAKe+GZtOZfdLWdseUgfcYT5mikJp/3JDSIkXAOjrGaUy+VJnQ=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2218:b0:573:3cbc:9760 with SMTP id
 5614622812f47-5825351ca54mr3056845b6e.7.1797548598979; Thu, 17 Dec 2026
 15:03:18 -0800 (PST)
Date: Thu, 17 Dec 2026 15:03:18 -0800
In-Reply-To: <6b21cb47.ece61036.3aa75.02b0.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b246a36.9b13f5d0.1928f2.0000.GAE@google.com>
Subject: Re: [moderation] BUG: workqueue lockup in devlink_release
From: syzbot <syzbot+8b4bc69c56da2e366dd5@syzkaller.appspotmail.com>
To: syzbot@kernel.org, syzbot@lists.linux.dev, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.

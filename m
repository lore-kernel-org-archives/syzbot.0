Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505497;
	b=iaqJho90QwURfcDbU72dvUXUKFaGhMXRXuAVSFmLaDmqbFTPYi07hO47ijBFmo3Iq4wQ
	 pkHU/oo7LwkuE1/JGYCmnCOxnUNa11OHbxGJreosriaPBHrz/wsTO9XWdZRJapszPhTNN
	 xf1ND9g9aUnhOE+vWnnF9/vtP39Eaa66JHolOOUyjSDQxt1FeEQYkSNPJ/h2C5SAzIVEM
	 CPCQelF57eDdTkS+xPhmQa3nRkmu4WRgtTLtPj5LGBXuqlx2wY/D9HHPjR/CrqvzOQk+0
	 pV6+OwcheMbLYmzlZIShl/eFepqrx2GKvDKTXEAapb7ZAV3oy9EPSHEKMNROk2xpUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505497;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HopCdFmHkNPptTqSqDyrjmQVEiANXU6vv1LcizlBZFc=;
	b=yT168kzZeG2Y8cIQE1YypIjNN9WEVOKmADobxziHwtv1IHTxv97wnREm/8DqG2K0sR74
	 EWzGGQLEJIyap1MZxJFOx/P8pLrgBIiwrCYUNE0UnFxOfaH1F3lLXQ3lXPs1sFbMS0glT
	 1Yay8qNL5F+Q09ihgeWhkACu4B87WwzUwwFqV7iafjpO3e9xgWPT3JNQsG0+YlTDpy3YW
	 YATC6+VcoD2E7AUUvKneJ35b+fGO07P+hW6nG7GVcyaU01TLqXMX7SinTFNXpzetRsFbA
	 5nVVXkvIlytHpGT7Fhbf1+lkDje+5cJGTFo4myq3Hdq2cB1h09EXQ8cK19TsBPwpy0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55010606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 00:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55010606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-59542d21b00so667497b6e.3
        for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 16:51:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505496; x=1799110296;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HopCdFmHkNPptTqSqDyrjmQVEiANXU6vv1LcizlBZFc=;
        b=CZbyoRcPuX3QAA9yBqeBP6qebA4YVfRucl21lX9GY18slHwmfPSpB/9ZPbMT9SjYY7
         nanNQa7l+SD0jf/yiFoGk8o2Xtfgcn0BFtBWLmzHOrWu7Lfv/4Al5aXhcjvRRKSstz2R
         j4SGO350A39apP+Lk8zJMYbyVtHFZWZVv+0YeHhX12MEK/Ts8dUEyhH1wBG8XwkV3+3y
         EctwoptvOtEwvI1FlzKDoTLnCOB7OtJ/HKnxYteQULqY2seaFuUiQE8O+LDew6yRzV/X
         ZujtK3UTBLECHqsrbIG47d5hu8OfBzgtACOc+ikR7drIeelQjxo7M6reUUgc/ojQ39hT
         ZeOA==
X-Gm-Message-State: AB4q+uH+Rdq53bQSM8V9Z8bD777xC8tL7IfMIfB02xvDvUUYi1TtIjIu
	a/l0Xc58rgbPJBa3Vzld91PQ/tlndgKDlrwBcGNrGQ9SO+3+cAP10m27rivA14TjNrZceS0MBEt
	Ia9KtjqXSu6Y3wMy1jkOTzgJA/q+0KOTTz4G8GDGob8R6Z0MwGV+eHj6tz6Q=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6503:b0:594:fb09:8eac with SMTP id
 5614622812f47-594fb0993c0mr2312762b6e.62.1798505496466; Mon, 28 Dec 2026
 16:51:36 -0800 (PST)
Date: Mon, 28 Dec 2026 16:51:36 -0800
In-Reply-To: <20261228200703.666939-1-ayaanmirzabaig85@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b330418.c835f8c0.2fdb71.0032.GAE@google.com>
Subject: [syzbot ci] Re: xfs: initialize bb_crc in __xfs_btree_init_block()
From: syzbot ci <syzbot+ci3f322dd6142623dc@syzkaller.appspotmail.com>
To: ayaanmirzabaig85@gmail.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] xfs: initialize bb_crc in __xfs_btree_init_block()
https://lore.kernel.org/all/20261228200703.666939-1-ayaanmirzabaig85@gmail.com
* [PATCH] xfs: initialize bb_crc in __xfs_btree_init_block()

and found no issues.

Full report is available here:
https://ci.syzbot.org/series/a2426bf4-da5d-4558-aa34-105113ff1951

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

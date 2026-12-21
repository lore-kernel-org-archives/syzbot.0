Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872740;
	b=o5/07mzYodfrrRZWRkW7/Q1Sv1U7ttiiN0+kVY3jyeIlMiP51HOsnbFk5H6PO8Eb50vX
	 SxTai6Hw/6J5vPBJiZYGkvvH6O2a6cm9M/Oo6oimlcRRpSJ0q06N1aTk7TJQfddRuGL4m
	 +UHX821DQ1z6bmOq9jBuzFf+lKZlSFYwopVa+Zfo+8+wOz0wMEyeqzkSnCM8bFV3LvK0g
	 lSUnxajBZrQhq1ru86xrr8J91t8SlKUxd6ljlSbjF87FlHGsHkqBKo7qoUBlSBTQ1uEiO
	 fKIn8bNj5xVGkMxyjSj70P4V6mPOhMGI1d83Nm572lUpA4SHfXVukDhQs8a6v2RPJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872740;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9yjew4talXb0n+//CqpwHrZNCzUXj4OWJPA/jBdPxwA=;
	b=2mxck5jub63malkudtIL4crcLqcy5cVTS5HhJEyZtg5x1nW6uAANIdPvMydS9+yo2fZT
	 7JywVvbJhGvS9kCxLUxFsuDAHilatqimI4zISmjGgbO6gcymXIo6AGUn2ezam1p79MMgq
	 pSyRGEY/CpKR73cqVfTwopOL4eULw4jtD7D8NO34hhei7odR/lSGqwsfCneDVrbrgaFaK
	 z3UnwXjNO9yW4+krzl4yo9zGpXYJBDh+dRmwZgJjZuddNrdC1tk3ou+hLKhCwIJMIAHOv
	 XNG+cXyaILNhKcXShaG1v8Z8CfCfyLsyR34h4yQq9Wv86wdEQgETn3h5zkRoNypZqjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1B0606A333
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 17:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804fb82ddeso5640548b6e.2
        for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 09:05:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872739; x=1798477539;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9yjew4talXb0n+//CqpwHrZNCzUXj4OWJPA/jBdPxwA=;
        b=W9faBrI9q1qis1xSWZmhIOUamT/NRW42IZXYqwVg7yaprG6ugchlKA989iphyaetXa
         4EPPf/VlfWUl4pUWLjz0wX+vOTEo09VOOQrOAMobTqu6Xuqman14chsRfGpvDW7MKW/2
         ijYMNs8jsm7l3NlfoV3g03ZGflMFwoBl3JEeTF1WA+i/0mcHgrSnEbCakdPBna0zxkGU
         6vN8/NfewRkxB70uAwj7G/cuxEl5lNcbFgKbB6iSz7ziPdjgZlDkLx3YItMwhCrlFagJ
         4/99gdJWCR8pK5N2Wka2isATvjUax41ilE1Z2i/4XRXW4Ea4+j16qsg9EJBXSUMHGCiS
         pxNQ==
X-Gm-Message-State: AB4q+uGDOZt1vIg351xXuJmywWcBugmXZoS50uRlBnqwrS4ZzyUf/gLj
	5kLn5h0p+1oFLywWS29D7ZZz0DWRije+bhjr100z/Tv2bAQH9FXJWxZNtSe+7va8MdAKBrG7iGn
	4k506/zKrJNMbWEGdnJvaLNuvSpp6uCl59Mo1/NPjeZjJYUI6f2YJ5ALSi50=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:f13:b0:578:c3ab:6abc with SMTP id
 5614622812f47-58541fa2c8dmr7040424b6e.32.1797872739443; Mon, 21 Dec 2026
 09:05:39 -0800 (PST)
Date: Mon, 21 Dec 2026 09:05:39 -0800
In-Reply-To: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b295c63.17e21be8.380889.029e.GAE@google.com>
Subject: [syzbot ci] Re: usb: gadget: f_mass_storage: use kern_path() and file_open_root()
From: syzbot ci <syzbot+ci207844767dd4a46b@syzkaller.appspotmail.com>
To: krystianmkaniewski@gmail.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
https://lore.kernel.org/all/20261221145516.1166281-2-krystianmkaniewski@gmail.com
* [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and file_open_root()

and found no issues.

Full report is available here:
https://ci.syzbot.org/series/a93ac6e3-4dc0-44ec-848f-ee198b0dce36

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

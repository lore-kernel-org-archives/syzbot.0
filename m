Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733689;
	b=r0Kk5USQSdZETe+E6lGpI+MS+ViXgibPY7lXcCnoGR0HX1qrWXHciRSD01Lg3Wqu9i+t
	 CIoLb6QNgZMh+Ltj+1Yhkef1wINENCi/f0ZPAMfA1MVzyr4FlRYP4c8LX11Q2da8ofOut
	 5F5QX/+KgxEBLo/qK1Vp3Z0bdSeEHpqceJ31ZGYjPuibiel0347Wge4cZ2P74wQQmyPYU
	 EtdrMC224XrLunSpjeZaN7ixAQKYliMCub3alsjNaSntUAQoWuoRNHtTpxsEjRGBasBoa
	 ajD+bB+xNFG+Gdxh9p9JAv7mrj7P3I71EIqoTq5QCSPbt21JvKSWhnpCLXFnAyZfEEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733689;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kQLemX1U9RZ96RKuP0ioIoo0Rg5CmE3tUdE0ghT/lUo=;
	b=KZKGQMDZLhoqFK1B5K5uKjfjBUIHCBc3Um0NOCYPGYc+3yhQXKS3IJexy4jaxifjDLah
	 NVaGpnJ1853dcP1l5gh6XZTifGa3zoFe3RmpfEDl09PRC7iNrNYA1s1vyrPYRHWi6QyNd
	 ReV5oDPR1siW1pD3iCYjWzmDQYcRsS+Bm4gqGOPbIR8haxFG6UpGPLrXlf5exDrezUiR2
	 5zE7rZUlyuWyj5K7qXlRQMb/I25xiP+9i6lJmzUzFQvufuHtWvq8Syw10o8DiU6QfU8PJ
	 QwDBn9JBsFeqYLOK1u6R/rghWcuRI33e6dALPO7zMI2HPPTVsXRFyDJSGQlmSlKpvEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED050606A31F
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 16:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED050606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-458326d2d9aso6700244fac.2
        for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 08:14:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733688; x=1799338488;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kQLemX1U9RZ96RKuP0ioIoo0Rg5CmE3tUdE0ghT/lUo=;
        b=LzyuglwiG05xHAwe6LJlu3zvFrxYaoZr2wXgqQcOFMfHYRSUjH8cKY7Wgz90rh7gCp
         RLMVcMz38gdfCv1ZJ8wTjxZNZFPGeax+LGBvaAw98u2brNxUrAg35CBhpefkg24K/4nC
         FkR1HTv1wtbmPxFqSPHS9bcayZtRvsZJYllm9MWwMeIPDMQQdItleIwzWpqA3DhoUliZ
         OCWmkinz9rdpdWbVyJ4XembkotmL08YqzRiM1nIleE4wb4KrzVui6AejXAwTogZEMYFV
         6dZzmPFprBMUPvsObIyWjOjsNmXeGPTermXRdc3tTS9Vq+VMXxMwIpxJwFW/B6otJzTN
         s9YQ==
X-Gm-Message-State: AB4q+uEGChVkcV/Q8u0KHEWjvgB9m+PEbTEunWL+F0qOvEc5chYMf65Z
	RLguWqltdmcm4p6bjET0JOX+8Aj7Jwn7oRVMz4k/PU63hAihrmi8Rjz0tTKdccSrvY8gU16AjY3
	KmX6iGNIy2BSSih2B8l4x/9bvCKzZKU0oT3lsVLTHL1egOLwbF95ujhyq09Y=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1308:b0:4f9:bc36:fc5d with SMTP id
 5614622812f47-5899cdbd1bdmr26122108b6e.35.1798733688007; Thu, 31 Dec 2026
 08:14:48 -0800 (PST)
Date: Thu, 31 Dec 2026 08:14:47 -0800
In-Reply-To: <20261231-dvb-core-feed-ts-v2@krystianmkaniewski.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b367f77.be6d0952.1f44bd.0031.GAE@google.com>
Subject: [syzbot ci] Re: media: dvb-core: fix dangling feed->ts pointer on
 start failure
From: syzbot ci <syzbot+cic0e231264e5f747b@syzkaller.appspotmail.com>
To: krystianmkaniewski@gmail.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] media: dvb-core: fix dangling feed->ts pointer on start failure
https://lore.kernel.org/all/20261231-dvb-core-feed-ts-v2@krystianmkaniewski.gmail.com
* [PATCH v2] media: dvb-core: fix dangling feed->ts pointer on start failure

and found no issues.

Full report is available here:
https://ci.syzbot.org/series/799ee446-797e-41f2-9a2d-633173f6e636

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

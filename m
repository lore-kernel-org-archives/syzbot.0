Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200302;
	b=IcY4FHE63SQ8qnDfYET3qGFG6txhM+MAia+rFg2DNn8ZTyN54YlOA6Tq6qgSigcMk1iP
	 mNc8Y4T//mYvT7iZz8C3ow/2GX9oYyA1XB7aK+xMkJjSDGyaGEh+jFCD+jDohmmUj6Xlw
	 Bb8OIQeF8zlIrDLSAq3G6ig3pbAqs8+xq1HZQlp6UXU8pg7quopYykEPMm1DIiyRyaG3M
	 tRxfvyGkEZFzc+sJNx1KV1xyKMOiCeC/r4JnHHFGa8NTZ1O5ydci70l3qUPIbT43tdca/
	 3WAH/PtqmIIFqK9PTBQDLheFTbfDCxpkegSUASdslkc7MbK7wLoVBxh9K7uZdXM9gkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200302;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=DbsEbOWb1AVvAYHrbAsoevYLZOHeVKS3YIscYfeywuN6yw6//VSuCOHbpwFkKtDXUuNL
	 tEwxxuoYX0HhWAFP3IA2x1ikLPFrohdgJ40dBVLm5st7UV9EQjkudg/S6fiiz93c+aPJn
	 PN4sYwQIJyrZCYEunAOqa3EvqhDCvz3Z0due8WW8P8W2NOkVN/k6eimo2hwcySJuB27P9
	 Li6wBjNLnCkENm1s1lqUAxN+Br0ppcTMfPmGzCRBYEYHv9rSL0IHoyysjoopJqfOMm1YL
	 7VMayrRxYI1oc5BFB2qZZvGMB68M7tqjC0HZoIYmvdg5uuugaRx2kMUjaYOgeKutccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237BB606A329
	for <syzbot@lists.linux.dev>; Sun, 13 Dec 2026 22:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 237BB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71be335b7b9so3271556eaf.0
        for <syzbot@lists.linux.dev>; Sun, 13 Dec 2026 14:18:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200301; x=1797805101;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=ywfqnulK6gogF/Of0eu59V7g4yV/7OsEqOuoNjfV/PBvYCxhAYHhXEXHJpUjvBe2K/
         cRAAQBqahx/++zu7qF1X3NjNORQFtbiLcfUJS91TFajVua1Tz07ahN5A/6EXOWXzF4Zj
         kWjH8TKqfgSBOU8BNKDFEDNd3bHuw1wnXtq+tVLsKQmpOLD714mqjH0DW9MGW3I3KVLd
         xFxP6No5f4XQ3mfJOG7JMydwTz9G46ORDjh1EjcTp9PhSv0uwxDT4zWEfTDE2V7zr/Wo
         bGrv6fd8e1f4JfVoAoR/oiMVLrMBxno2tZ85vsUroTkkPaLkWVPkRSDu9ATg4mtFchdX
         +ZtA==
X-Forwarded-Encrypted: i=1; AL+hErGUQy9yuM4sMEEJvOxPWyeb7ZivY9DLuo67E02trBIEKMx7TdiqkFxFK/NEQW+mo0tJCKEhBMw=@lists.linux.dev
X-Gm-Message-State: APuU4Z9V7u4YQmjiAH9F9rhIQ6jFPvhP9Xc8RNPkV4lAS1BsYc8OQk9a
	stUQKNUC6VfxycmpcFIyHvu2+CdVgJJcxyiJz7CQ0hT7xagW+blnzTKhCuX3F0umzzV9w+v/gFJ
	ynQjBxXlsWTeRYRPThabBnRvF+AqI7lMdVN7LJcezsIgNPg42zUNleCYkQ6s=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1ca2:b0:71b:cf27:c651 with SMTP id
 006d021491bc7-71c6251cb73mr4879872eaf.77.1797200301221; Sun, 13 Dec 2026
 14:18:21 -0800 (PST)
Date: Sun, 13 Dec 2026 14:18:21 -0800
In-Reply-To: <6b1e9596.c93f39fe.28201d.0053.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f19ad.77af066b.f53e0.01b9.GAE@google.com>
Subject: Re: [moderation] KASAN: slab-use-after-free Read in composite_setup
From: syzbot <syzbot+1eb2c54aba66afae2cc1@syzkaller.appspotmail.com>
To: syzbot@kernel.org, syzbot@lists.linux.dev, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.

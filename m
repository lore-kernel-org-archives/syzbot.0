Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426925;
	b=3bFux5K3tVztjnt1o1ALE7b9HsRKaoBL4pRArVMtDzx3zSJ275gFQdrImJc3ul0p75dg
	 pSCPkTQ67fmCaHjTBF4m6DJ6K08cFI4WvBe07U0UFrthUuVoaWKzWnJKzrTD0wSCR2LTp
	 fFgIPWwrc+i7NY8d5tqaC5WbdXDTj5XB760jWqcVwTCd8UPt7NLaPU4JL7HpoYoX6eV5Q
	 XDVSmzpfpiayi17mlnnQVDXBJ94NnuwpmulZl4Jddvz+xudJQVV0UY/eDXMtmYN5RyQjf
	 TdG4VxqhB6/jXwefXmnqN7KVt+2Ceao0v6DUc/2JonDf7fQlZGvskfBpTCjb01sQUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426925;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=hKVBrCHHXrBEjk57qBX+gDQ38H4e6ui3kRlTf2GyUTrS7IVqUsmQDcvSirvPFeIE0DWa
	 2EjyoNz7+AF/0FrxBBzKZbsztKx2ynBJ7qRUjP9dhv1R7hiT95DH5E2eDmpsHczmB/BRY
	 pfx4rtmD3qsmIv3BLLIHDITDkW3rqDAQKe/wkoKiYb7OG+1oz2qMsstRFZWGSr2GuSxak
	 EaXAdl9zy8Ne01tiqvVvslNbnrPJ4ytD2cwZCSnO4IfB1nK0Ma/d1kCxdmH1WNxBkMYib
	 DHk138WZgwr1BNwDWihQgbD2WMH2+HDrvWi/g8wFVWqZPGWyp3IaQGZGbG2RKrGDmvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF76606A327
	for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 13:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF76606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8255327a28fso1928528a34.0
        for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 05:15:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426924; x=1798031724;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=c4HmcqTMmY+ai8dR/Hl2ZQxHUbXhO2BnOCDrocsiy8BrzmSLAY9gpyicnSJRcGiBRL
         h2jPkQT3HFISdIkfNJOHYdLm1pdKk4kyQtVhLstVOdjWpAlxX4GyLkVhC/PzIETUu5ez
         +7ZqdHRz/5hNLURqlpHvSurb8EhO2f+b+cCcJ01n7nKydIpCsYWbkhLxDbro70Jc0RIl
         fbfbo/0+sYfYQPKMDK5BkspY8sShcd2wFSc2iFWVvHJbUpZQBLt9ib/9MVfYg1sj408a
         cAqt55Q/slBKUVEO5FJ/SG+vaE/EZiwFb8sUYnIeKadN6JVYcATs0NTcF82Xf0MK7Iad
         k7Gw==
X-Forwarded-Encrypted: i=1; AL+hErF7Z/vSmMx9cc9DBemjLhUbKMHu8V3p1+WCljq/6qKi1qkK4hTn4VxJkD//HGA/PZ3oBfDG7VQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uF8QTYp5fw9Csyhck1deD4/qmhzEZhAi3iO07xfxVEA0oag9xHY
	lseecOjcpNogJQN2ER0XiaepRb1JshSd7aHYK/sAZrpFlBHEE3SfaFNQc3f5380RbPJgQAW2IRV
	AqoC4PsBol4bi0w0rpy/k3b9QAt4NY4/8ClUyZXTBWgRVsVoXsHPdqsEqiIw=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:f1b6:b0:71a:f082:3c88 with SMTP id
 006d021491bc7-71f68714068mr1757729eaf.15.1797426924118; Wed, 16 Dec 2026
 05:15:24 -0800 (PST)
Date: Wed, 16 Dec 2026 05:15:24 -0800
In-Reply-To: <6b1bfca5.66d32aa5.2571cb.000b.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b228eec.4d0c2b3a.33b95a.0005.GAE@google.com>
Subject: Re: [moderation] WARNING in ovl_create_real (5)
From: syzbot <syzbot+4dd4e786972dd506f956@syzkaller.appspotmail.com>
To: syzbot@kernel.org, syzbot@lists.linux.dev, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.

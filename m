Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334958;
	b=nOtAewj3CQ/1Jj41r5dw1zcOgvHvxXDuE9eT+bpsxAyl5/62mN0+LSmphqK+u7sO3ziL
	 pAK0tMPjmFH/14feu+ZkcJgbQb54JH6duxuwv9CI6ge1fvTwoyqXxzP8k+8YeZsntCirN
	 WbMBP2v1nVC5spg8DA0AYnf+o43/WPAxgm0bOqyxsnuon/5+7BnNIc4IcZhpYd0gX80i2
	 OMtX4h0Pm/aokfEGeprJJ99wh1gujbuRtmwbRMae6o8Xlq4w2IZSdBC//QssGvL2Cn5i0
	 ep/mYfsNaFph4bSAwYMgSotapFCQ93xEwMJxDMsd9ZdJgZ9G0hCSVqHjLdJuOTTgCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=HFeHaqZBpQWXfvjbRTSTJQLYMkQntfOQwgZ9nEesw6A=;
	b=hjaUAwbSezw6xGs4NRU/V0SbzqAuEb6EceBy48ivpejxII+Cd4V+9wrrPT4CSmfEkivZ
	 e3UnZ8dhkQr+qTKw2YrIbz8Pu9/ft2uP99scskR27z2+nfneyXhl8ua23APIx4qujmE92
	 eQMEn6JfPTpc+hkAuJOdtBef0QXWfQv0hJel+60w6Vj/g0OXk0MgLFy+N9bG20eVtKxxX
	 Vff/tY3VbOlQNvlAp9ewgxwryo9pmjBuF3z86J/mpSaSTHbRDOlVIvQaSiCru/9Jg2ika
	 oJ0j3z4t36LMrZh9O/O79AZfbMkhof0Nro2x3j08Y8A+/35pWuuINJQht5P7sIXr1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920A0606A32C
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 21:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920A0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71bbae270c0so274636eaf.2
        for <syzbot@lists.linux.dev>; Thu, 03 Dec 2026 13:55:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334956; x=1796939756;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HFeHaqZBpQWXfvjbRTSTJQLYMkQntfOQwgZ9nEesw6A=;
        b=cu0zvH4wtqwAzL9VtuPYlEYgd3UXSoMfL3hzXN2T5lKVq9SqgV9BzTCGkz5zShwgmI
         BB3i/dn95hRjWFSxtjJF3/DrbIBqChtWq43dvzJ4RWu9U7kAPHoU+rts5k7hhrtn0z3m
         Rmp2lIuqWYkk2KllNqQFYGeG9ljq6TQyMmln9bjEgLMZLgwhmHL/ln27zcWrsu9TYkZu
         I/aGhsGhsvVZjfDqD123/42IA1cnSVmpp2aMQVar/JUqDNviL45s0k6EfrZ5TCKyj35b
         hfo+KGSy5Ay5R20/TY7JkY2jwLu8cNjWL09AeJw28znvjuJnmcXnN21fRXRH5exi99i4
         fIFA==
X-Forwarded-Encrypted: i=1; AL+hErGaG0R0H/CKsUOrb2ybJ4YXXLM6DPG+tJ7YNiUg/6xGSf7XzY4PeGbANbLsurOiLVnVlDhpSxw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+80worV2zGnDrDqbCo5x4H+o14paxqfTKBBL7xHm9I9BxUZxf/
	1iA9qazDqbhBtZ7fM+mlJTqW9SJ9jUphaQwpdf150vLh5clNwhKK4z1N9xOrwuzx1QSY+MbRq+l
	Rznvvz9zsAXpgXfjdcjan6pUytuN1Gy3RlM9KjrXwfTtUelzVjIvZ0J15QMo=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:2384:b0:6dc:99b3:2edc with SMTP id
 006d021491bc7-71b3959c820mr33930355eaf.84.1796334956682; Thu, 03 Dec 2026
 13:55:56 -0800 (PST)
Date: Thu, 03 Dec 2026 13:55:56 -0800
In-Reply-To: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b11e56c.d903dc2f.c40c6.0001.GAE@google.com>
Subject: Re: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
From: syzbot ci <syzbot@syzkaller.appspotmail.com>
To: linkinjeon@kernel.org
Cc: ernest.borowski.git@proton.me, hyc.lee@gmail.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, syzbot@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com, zhanxusheng1024@gmail.com, 
	zhanxusheng@xiaomi.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git

Patch testing via #syz test is temporarily disabled.
Sorry for the inconvenience.

> ntfs-next

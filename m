Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506179;
	b=qHFguP4U+ApYGAMi/FGT/cmlu0YJGidUYur7b3vI+4ZwiYtKyJTjtamCKh4AYmje4ZiI
	 uVUzOdL5QjUeoarsVsZ6FpqAe1LcHMwEhPQerUUe5pwyP2fPQF0GVa0mxnDNP7/8UNIc9
	 VoNcChmoxg8WlFuPGR4aewWz2y69i8UyWiMUENXvkPaC7iCez1WlISdxWWXSxgqU8Chpv
	 095BqHW1XXfTGhJlVqT94V1PM/ktgRVOhwluFc0FerFXM9Z6+fMtRkfloh3TfXIOGMlXl
	 wo0tALuJKOAtnN3nE00zbcQJPdgsjzFnQfZCTHEmouSq8eE2Bm7c13NeOE5Ap9tZB3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506179;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=WHs5oLkOlcY8zoHuQYGa5FHnOut5uydYkebJLhrprD8kXYluFRCSmTb+hD1rN0x13Xe+
	 pwmxus3FBljlROVAv0o3wuEdtJCrVL2BhfChJfYYvmnrRELuxtFm1H7kY1gCc7VN1c20v
	 7zB6BJAfD2jbZZfczfofPl80xvAyLS2m1tYqDFqnQ856lfwLCorWApTgNfylzrhC95ZoE
	 6Oszat0e5HhA8Birk2JTQHqDr411UKm5rIb9tNL/jwGnTy60M2KDd8Qiv4xIm/LkzuC63
	 63Z+9/UxbAJNgd9POOm5EGMu60mBXHeuYeLZtje8iXuy46860T9qu6KaAAXY7+QAXVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04639606A31D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 11:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04639606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ea2c058e67so758817b6e.1
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 03:16:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506178; x=1798110978;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=IUjUY7J7zMXYyNw+7Rypu2HvFamNxzzqpaJt+gGgnQRfUsgPq35W2Wa2F7JGn0CW+T
         ioTurZ0kOj4pvO536h/sZLKYqLd74jv+Thnr4KSraeEqH+FkgukOBSa5aVaX8+S/pDKr
         HkTaaXsb8U6ccNqmgZK/PFotacpg8YL4hqQRnroKd1WrkoWUED6bEOSRhaVPpMEbPojc
         KyTQgo4nv/yLXEZpvpW8MKoYouIJoKw2y/69vl73lCiKJz3GDA+YnGSy1M6CIv/xTSms
         lF/rZ70vrXwvEhbbRzcOwYsQ0gsACYfwRdRonRXZUaGqaK8AhyaeCVQHZn0LuepnmuPD
         JWww==
X-Forwarded-Encrypted: i=1; AL+hErGn3fZ6MZ04r7igPZ6JGRyirhGdmKL4OBN1SBbDGKIVLuyacDiKfnLHV8exw237aeb8KNWbUNk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHOEHR/mVhvs/t/MH1ZnteFhpTYJt3v7OgDfGKb0vxC4B+3JlqT
	xeoBE0D4CUAdm7iHTEd0i5iEt8BIEC1hRBTKgcxbRK7RTB6/EwgzAINA4iuVBQcJ4ERBzW9iM5u
	cnTeee6zUwy9ZI+vfFXuIxDm4Y8IgXAPJuvfTeqTdUkNO6V7OXVEDBFuEV1U=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c1c6:b0:580:3763:b385 with SMTP id
 5614622812f47-58272340927mr908917b6e.63.1797506178147; Thu, 17 Dec 2026
 03:16:18 -0800 (PST)
Date: Thu, 17 Dec 2026 03:16:18 -0800
In-Reply-To: <6b213c5a.de89c5d3.17db57.000e.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23c482.24c498d1.e8363.0009.GAE@google.com>
Subject: Re: [moderation] memory leak in inet6_create (4)
From: syzbot <syzbot+e742cad7d71d21630c7d@syzkaller.appspotmail.com>
To: syzbot@kernel.org, syzbot@lists.linux.dev, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.

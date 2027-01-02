Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849979;
	b=AxrZC6cGYs27VtH7JetJ7UMC7DArddf1iquF+4GIYyqwjYdPRtnx755NII38uMIhQ20H
	 /7TpTjihX3m6fxwkqSUBTKZwWiEtImjkjJclhl4POPeRcPVUwKKLANpGkg0pQ/i+P0fj3
	 iM21B5+CrCK6voxUIa+DZBKisqMmbSOR0KiRkBX0xImHN2HRZyU7K1+t/RcKjwnGkikCR
	 obLVBp9n79vCxJBM7n38Nie+tr1esLU0OIJ0ZiU1+dS8fOZg/6JT5mAdaH6EGKsJzn4KW
	 tqBszByDUA6W4Q4S1qlX69/IbWBVYyqZ2eAXF7pBVKj5SZUFRBq6pd95fQPNcaspLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type;
	bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
	b=QmhKqRVdy+lKelOTrEfJvCDB2hLgduzxw6Q96xLK7MIwGwhTD7tKCJ8mRIcqHB+5zXQD
	 cfsrYfmq5aJfHGEEhbMA9xWQHPVSybqfK+jtOJKqOvXng5fxLMznHo+e9bR19Rd19/Kkw
	 WJwSWOJsgFVNtp8I2WSdQkEBjRmbkAhZ/Di8FADTRQJu2o0MhOIwZYT/FQ8mTTTH0JZzq
	 ctpBgp2y2qYBCU0SPU3AESR5nUCkzW6oa+frJo18nHfv1LMrm2ffk5HrwBdDNlbNQuM8X
	 j9NFTfKP3+fMGLBYeQ6SY1tPig5VcLvcxuyQDDQHIc/2LEdsXcb2NxZMdkf65GJZykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cgjxDm3+;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81565606A683
	for <syzbot@lists.linux.dev>; Sat,  2 Jan 2027 00:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81565606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cgjxDm3+
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92651848f35so59910306d6.0
        for <syzbot@lists.linux.dev>; Fri, 01 Jan 2027 16:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798849978; x=1799454778; darn=lists.linux.dev;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
        b=cgjxDm3+ZBjFBV0Sh1FPJJMDFNFgdQ+JMQqSt7YQOEBtKIQhwhHlzaBFh3QHmw2uki
         PJ5t+wEhJYImKa1F8844xO/YXi81008e0No8LCnDzyvgHal7CbAkDYYAxmunPVdQ7/ZB
         LTIPzHNxb6LUmrk5ddyTh4eih93IWMMrLN7EzP6Qu2q0z2fEa4u0cSLFitMCuuBBnqyT
         o7tAuDC0cWF4CX9tOxa9gaqEtpOdV86BQeq/qOPIn/wTcmeDp34DqV8lDnm9X3qBkZV8
         2HHcVpjZksXxYmdP/3X5NeAjuS+oqeX5jIZSdUniIAH3Wfqhqod2bQZtOB6Rw/GGrhZa
         Qq2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798849978; x=1799454778;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDZ+G9a8CQKrEdZBOTry0PrYkZiySTPerivQlFYc6G4=;
        b=Q6YM2mq3jAJRexUP8d90aLMAh4NYR55Bsqgv62EcQV2XKFer4ZoiTgI9zQ6XKaUOvV
         jiJzr7XvEKkV88/xWjkGk6bhsrqIkAp8MY74bNjxJKI6aqHQgGQMmMKCDZam+RDyBiMf
         ovVsg4kGyW500AwOCT65IxfrGrAAF68uu/HEw93x8U5qck4Cy1XqmeX4mD0nyFi4dWn8
         OYgDLv7S/Tq2ffAfe2X58xwokapsNqMVgFklR96JSV3RoaJYK8seRn4KGcsDBRQERSac
         8Bc9qUZ6rUtYU2YCwkPeqKFA8wlSdwhCQubmmblB/VCfG3fsVoOQh0HWA3exfeTgi1IY
         +LWw==
X-Forwarded-Encrypted: i=1; AL+hErGEcW6Qb5TqR3cXd4RyqZ+3XtABiUzWPnKJDaDaSqyfr0AK8JQqQLTGO3GAE7sL9G1rhFflRGA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFxsFrwil0hb+BqWpP9GGNj1k9CQyKtLOujd3YUJVJDm9UQO2fe
	DApfMxZU/YD+A0IrFct325fHAM1wCGt8K2BCjHO/xEENcyGSYo7PBCyf
X-Gm-Gg: AZFdTZebsuvKEhYzqO5IrCsVbk8DNQeZWTA8F7b+wBTvPTlvTIxkwRixGV8Fjzmwr5k
	ssMCmS850Qrt31AnySNCw4VsxJJAwBP5AAVyP3cYkmobTUNzjlqUi+XWhNfjIvhYVSxCmbAD1r0
	IGsVbTQBpiVYk2BNlFcl9UAjKY+6C57U9phaAsup1Qz8vX8+LUlFo856bvUzUXa0Qh2l9J/MlxX
	gR9mj6So+Cu1F6MFkH+zTZuKd728A9YhKOCcvetI9dggiQfAaf+Z8PW+ynerCwQV9uomPf+FzQ9
	DEu/SNgbqwWjUmegSxGdOxM6uOwIj23MOwHCPtGqJMws17fhmLu0h4tCyRU1b537SPfsrv3MqYw
	23btphW+1b49fWFOQgnEsk26hHh0+F2WQetRInZiQbQmjl0bIsnBg/YU1jvSqNJmYxUtKFi7KbE
	pvIUWnkrjDH8IIFxDUElCu5MJNHoZPwxGTVXA30s2q9Wrg9/ZB+Gp7HHWI97/zUT3qhTAsiq24s
	p6z0DDa4kHRRzStOHJ+CVzOUqC4BcTqhNuVYSH0v8p2ayzk1tT0R2I+kv/jI+Sg+zwzc+xaeYcc
	ODgV/GWE2CvI8rCQTmVMzdXY/x2pm2fgNHp0S94CKA==
X-Received: by 2002:a05:6214:3201:b0:921:b8ca:a064 with SMTP id 6a1803df08f44-9249fe84831mr622646606d6.47.1798849978381;
        Fri, 01 Jan 2027 16:32:58 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92499e66774sm293868416d6.44.2027.01.01.16.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:32:57 -0800 (PST)
Message-ID: <6b3845b9.9d65e699.142e2.202c@mx.google.com>
Date: Fri, 01 Jan 2027 19:30:26 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Takashi Iwai <tiwai@suse.de>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev, syzbot@kernel.org, syzbot@lists.linux.dev, zzzccc427@gmail.com
Subject: Re: [PATCH] ALSA: pcm: Fix race between non-atomic ops and drain
In-Reply-To: <sashiko-outbox-295091@kernel.org>
References: <0194bfbb-9316-4658-ae48-8fc293c86ecf@mail.kernel.org> <sashiko-outbox-295091@kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list

Test results for this patch first, then the two review points.

I ran syzbot's C reproducer on 87b69755cfd3, with syzbot's config minus
debug info, under QEMU/KVM with 4 CPUs and panic_on_warn=1. No delays
were added to the kernel.

- Without the patch: 7 of 7 boots hit "ODEBUG: free active ... hint:
  dummy_hrtimer_callback", 8 to 63 seconds after the reproducer started.
- With the patch: 6 boots of 10 minutes each, about 337,000 reproducer
  runs in total, no reports.

This corrects my comment on the RFC, where I said the reproducer did not
trigger the bug for me. I had built it as a 32-bit binary, and it only
works as a 64-bit one.

I have not tested paused or linked streams, or real hardware.

> Can snd_pcm_drain() still spuriously unpause linked substreams and then fail
> with -EBADFD?

From reading the code, yes, both for linked streams and in the window
after the stream lock is dropped. I have not reproduced it.

It looks much milder than the bug being fixed. snd_pcm_reset() does not
change runtime->state, so the streams are left running with a matching
state, and DRAIN returns an error. In that reset case I don't see a way
to end up with a timer active behind a stopped state.

Takashi, is that acceptable here, or would you prefer the check in
snd_pcm_pre_pause() as well, or no check before the unpause at all?

> Should the Fixes: tag be dropped in favor of Cc: stable@vger.kernel.org?

I asked for that Fixes: tag because this completes acac7b5e0734, but it is
true that acac7b5e0734 did not introduce the race. I'm fine with dropping
it. Cc: stable is only in the mail header at the moment, so it should be
added to the commit message either way.

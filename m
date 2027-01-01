Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844201;
	b=SjPZx42Uo0h5DJpnm5Gd7uI4fiMclVFM4tvwF40oMGCxof9C6j0JFLYffuz7IqbwA/pY
	 gI77xOZBquRkTkcE9n8XhrN0X0ve1nZMwSqvcoMUolGj6qptCw7DZfSYZQwhXk+5HAU1h
	 YYaN8uVAvsLSaK+tYLnqKNKlg9eKg2LzvXGyU8IiRmKWwQSkvwgt63kwQgE7TjIMLCawp
	 gIoUpf5mkJC+FnmJcKxJhT5t4eDLchD2VSbGxTEAD3DqArJQzCQ1h2XsvtI+3/xXJk59e
	 t0Ir7iLPDLl3oJW5SloQWI2lpYjh1Dm3cCWEoavyu4e7+seOZBklX14VXXSraLU1X3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type;
	bh=/xeN0s7ZTYagPOv4qb/AKuwDiGrkXK7e1Z4TaDldnAs=;
	b=dMgb2m/m2GOnn1p3lfp2v2+T0ohAlMjdY+iXKoFozH6WrgE9hp7ssnJXEWoMYwDirHCZ
	 3EEnLQJiQRs/udK2SMDX65mVLafvC60UynS7PAvEzc5ptCJV02cZVZCWFPq3m5YOw2JGG
	 Jg5PMRDX/VJOGHKZx5tEbpSzaXvVqw7UIFqOAbjjpXoTXJl/FJaBMrLGfK1Bixog3Yfiu
	 I/vlVM/A181WwKlCP2sSdGRNbwCeHxv/hK23e2s8JcuOxq/YKi5cpIzZVI7wYx7R+//Wn
	 /gdyBFkRC7Me5pA/4XCp7xEaNa7xkw6vv0AYTa7XB5OxUQt8p97i7y99D0qXLCc3+RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7IQ5ky8;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31477606A31F
	for <syzbot@lists.linux.dev>; Fri,  1 Jan 2027 22:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31477606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7IQ5ky8
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93a40a9a01aso1214710385a.0
        for <syzbot@lists.linux.dev>; Fri, 01 Jan 2027 14:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844200; x=1799449000; darn=lists.linux.dev;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xeN0s7ZTYagPOv4qb/AKuwDiGrkXK7e1Z4TaDldnAs=;
        b=D7IQ5ky81VsAyGUJP+t/PktwOCLCRtet5hz2CrxrO+mKXXG1UGfyOW6BEhSnbDL2vl
         L1pw/Ze5HYX0bOTBLh0oMfGqCuu0yc/hpvEWJ1mH59BUHoP5LfDFqtK2q+ODovX44s42
         DlwU7xu2DhnShHDm+D/DLXLJzQ3BSPsSWCPUnNprDRcuwJ20k93QLr5qcKEpnIXoOAqM
         AXB40R0seYQjt2qQJBJdsZPsg03IAjmEDSUX+3HwSyI2ezJFgzjLdqq4EDQjFjZsslxF
         Rz7H2iXXQ8b0gQB01gAYcZI9biXLiTCanIWB4Clq/VEfOK8thN1GY8yuH2lN7ke1fjkL
         EdBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844200; x=1799449000;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xeN0s7ZTYagPOv4qb/AKuwDiGrkXK7e1Z4TaDldnAs=;
        b=MQh94NL8wCIHbQI+aFarGqVxMVcZoW+kk7+aLLeDjQ/oIyzmmKswXeAnL3+DoJBYEQ
         hM9ZP6i53L1gITGEsK3eODdxLzlk8CzBcGmUJMIri3tMmKnScG2qlewNJ+UmYOpshxJj
         wlZKlmmAu63cWQJ9iAScrSreSfV9AKyrP8IbP59ijCSGh5XlbTA3wkPK+w/RoO1TJcdJ
         5dxt/RtQvxqmLjhGHVSNRRcts7N2yVhRpLkv78g3nIojwuPdO/EINdq9tLOa/iMAY3BG
         gRvY/ohxjTswQKwW0fwhGDixQo0Pjj97J5azE2ev3MHIpTF9lUvcYdsZui59oyFmUk9x
         fq3A==
X-Forwarded-Encrypted: i=1; AL+hErGVVDhMvfVHl1z3EHeUExvxNdkoLLxxfnyuSPuC3TLOwbxF3w4ZWWOOvnLReXcYJsBSqI0zIlI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFTa79uVGHhSvrBUGbkeQ1FnFtj5VxcrRKTT2+w16+wmVH1c4DJ
	VQp4iwgFPS3rVJ1mjY3Do6c90XseozHn8WR9apXlHRFKPFQ5Ef0Nt/ZN
X-Gm-Gg: AZFdTZezNHJNzGDgAQdXm4PCKIt28j9l9TIuPUC6PHFXPZr/G7UK3abMuk5PpeZtLBC
	JHrJKozlxmwhnJzXMKA5SmIPrfliTVof00UEeaRaAzAXg1JOShpYDjPKUZFK4M4LT3Vs05dh8//
	hz2ZlYLqMQ77kdfMxqWewRUZyJW5pcCVxTGLwXOhvNmYr/NLC2MeDg77zbpZA6UY6WZVraAPSUR
	xV5HjovKi64yGqfT5p4UuAp1EqF/mMn6icBwg7hDm70NjHYotWUqJsnyoBV8/2ywTYl8UmJ62lz
	Q6K7yWFf3bHNd4M8zUPgDyYIeHzxsiR3qHWGnUUiMB6Y87OMwS9J6Sul9v6t1fOTF2x1Q4eydmw
	SYB8xr46ShykTP59qXO6aE0W4MMrESr/n1peIjhYdfIzyn0WuhixTy7H/XaX8cbmCrAm+ze/0YV
	3sCVCHlvIDB5ahGdQje76FobVhlkJYecjO8A91qyxqH26kY9XG39IMppzRUNI9pti1c14+As1YQ
	le+JCDay1Rky8W6GMQjANFeIsJZu9ibtd4rP7yCAK1xqxQxPy+IU/R4d5Ox7B5cPfYg+K1u7MxA
	2o9UZIzkMeF5cuhjyj2yt/KBPFiJUhMEmK+DjtI5Me/D03O2cB3xPrRgXF84How=
X-Received: by 2002:a05:620a:178f:b0:954:1230:ead4 with SMTP id af79cd13be357-9562b84314dmr5624062385a.17.1798844200032;
        Fri, 01 Jan 2027 14:56:40 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953486285aesm2950246485a.28.2027.01.01.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:56:39 -0800 (PST)
Message-ID: <6b382f27.f17c6248.4f852.9981@mx.google.com>
Date: Fri, 01 Jan 2027 17:56:35 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: syzbot@kernel.org
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC] ALSA: pcm: Fix race between non-atomic ops and drain
In-Reply-To: <ae3276cb-b46a-4127-8736-3397a36a55aa@mail.kernel.org>
References: <ae3276cb-b46a-4127-8736-3397a36a55aa@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list

> Fixes: b9dada6bb7eb ("ALSA: dummy: Use the standard PCM sync_stop callback for hrtimer")

I don't think this is the right commit. It removed the unconditional
hrtimer_cancel() from the dummy driver's free callback, which made the
problem visible, but the race itself is in the PCM core.

acac7b5e07349 ("ALSA: pcm: Fix race between non-atomic ops and
trigger-start") closed it for START and missed DRAIN, as your description
says. Please use that commit in the Fixes: tag instead, and add
Cc: stable@vger.kernel.org, since that commit was also marked for stable.

I tested the code change on 7.4 (87b69755cfd3) under QEMU. The
reproducer did not trigger the bug for me, so I widened the window with a
test-only msleep(200) in snd-dummy's prepare, hw_params and hw_free, and
issued DRAIN 60 ms into each call before closing the stream. 10 attempts
per case:

- Without the patch, DRAIN started the stream in all 30 attempts and the
  state was then overwritten with PREPARED, SETUP or OPEN. Each case gave
  "ODEBUG: free active ... hint: dummy_hrtimer_callback" from
  dummy_pcm_close(), as in the report.
- With the patch, DRAIN returned -EBADFD in all 30 attempts, with no
  ODEBUG reports.
- Without a concurrent call, DRAIN behaved the same on both kernels.

I did not test paused or linked streams, or real hardware.

Please send a new version with the tags changed. The code can stay as it
is.

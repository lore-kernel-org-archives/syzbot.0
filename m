Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828048;
	b=qr7oEfwAJuy05l0MyYeId+qsBS6diwiBNlYzbZ9usst5IpEbISl8cw34I2QEUxg2HlKH
	 wjUBkMA9EDoQM5Vn/qAdbzsgx8mwY89greDhBjhurgSiXStghVYY7Nzind9DTFSVkwhtT
	 u2Zzi7pYc4T5zrRFoOugAzyoXQO1LmR+01kHx91HdVUyTjMzT0NdKdsBOerko2ltCR0HX
	 vIsb8FTNDvbrrHewDEZIZZVdxnPOoQABL0JNlmvTjUb+5ujJTfdx2HZVBAbrY3nl3ACkA
	 88rq4gxMU5qM9GhyBw14e3GUkBl5+JbxsNkZ5GmfmA/4UYlYxD1ZRi0HtS27mkx508Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828048;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:Subject:From:To:Reply-To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=qacswuxR4PtSXJekcYGjc3v4GjBcuYoawDFv/kxbdMQ=;
	b=dMFkqSk3i8hc2Ocq6v/jmIq7le3Og9CZLY1Z54LZ+RBZWVWZQsTOvnOIsEruNAwDlvTW
	 TRuVjRf402uQUTPr4hX+BB1hglD/2E47cis7tonPx9Ivkekw8Ec2GQ8EK67WhyBO49EYG
	 UbDc2Dg7FCboPD41Gq2dtQlhuaR4BLnrrjY5jNw1S8ZVqlktvT/H9Ny4JTXKSJdt2Gsdr
	 XDHqcvl06os0G6HAGS6eg27XhxgIUDsPacw4HjNxK8TPxj3EnWSmrMztHCHL4+b11/IFc
	 WulgQVIOcgAO/u+gjxm3ui04QOH7+uiyVMxhwfh9/w/K6eY2QJIYTSv8l5pdo6l8KVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dDYP5QjD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5140606C391
	for <syzbot@lists.linux.dev>; Wed,  9 Dec 2026 14:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dDYP5QjD
Received: by smtp.kernel.org (Postfix)
	id 947A11F00A06; Wed,  9 Dec 2026 14:54:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796828048;
	b=QqR78UtrZxNSekU4FcKQkG15LR2q1dNYcKBYm7tPl0BhpDE2s5CI2q6Be4XG8R3KsPWj
	 NaFMgJPTbfgJmouy+X/jGl03YXzaBf5HUaVSxUpxCqJyNnaRjNI0OSOZN8JmufevEDbcK
	 UTYBKeqHF9JQKZv+2FvBY5UGZE259Eo4i6LPwMsojcAH7v0f9UyC7MigpgO215sJ1AAje
	 q0dPTEY5hKQuvt1/sXCsJ+RIzP+elVgqRpJY55RSRwiP0B4Bk3pHA383hHMvdvtl9cZ6o
	 o8SC8WE3q7QWMBwP2Mqrv/L3sN8rRBHiAau2wLJnvr7I/sEhNl5UrCD0GZGX9CBIAQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796828048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Subject:From:To:Reply-To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qacswuxR4PtSXJekcYGjc3v4GjBcuYoawDFv/kxbdMQ=;
	b=xVSuDzuK1UiB69H5g0KKlCSi9noUA5ruZyJ6l5IlIQdcivqVRvHMFDu65Wys2mq6ffcV
	 F1lRqyHTtW7FMc14vZSlZnQEobFmcbvRMH+FvIIauFd3pmYSLefGQ2IefLHsQ1ncsszPx
	 U0/FMJehTpPZX9AIFYIHntdbelInSpLk/prpwLEIa18ZbHC/vfhVu3Di24TqGc7D3u2w5
	 OWm6nv67KldaDRm35dcyQIhaSlVw5vuiGx1wNDXoi20S+lO5qCd7UJgPMFqp+/Mwyzh0P
	 gw0+nOUXuGbvs2mJA0Fi5H6+GdOv+/RZ4yddfgAiKV3D6s5qdQ1DvLKeNM3Rr/v+HjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dDYP5QjD;
	dmarc=none header.from=media-ci.org;
	spf=none smtp.mailfrom=ribalda.com;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D7B001F00A2C
	for <syzbot@kernel.org>; Wed,  9 Dec 2026 14:54:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dDYP5QjD
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org D7B001F00A2C
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=media-ci.org
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=ribalda.com
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-703be215729so417706eaf.1
        for <syzbot@kernel.org>; Wed, 09 Dec 2026 06:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ribalda-com.20260707.gappssmtp.com; s=20260707; t=1796828047; x=1797432847; darn=kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:cc:reply-to:to:from:subject:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qacswuxR4PtSXJekcYGjc3v4GjBcuYoawDFv/kxbdMQ=;
        b=dDYP5QjDEV81093TPOYZvwDZFor/hPqzmsd2tg2r15fwMLihl6bAlJn+b8dWbfdlvT
         Gx0qm5x14ADEykEMnB7eQGkjsqQiIa+4TUkhVnBTsFuQ2WkKNuOUJawiQHbH1ZqAUVoV
         i5pPuTujKxjVGkZ8xpk0/zK+33bPI4MjZkFTDmUKQD0p3sSSqYJ76A/lNuKxZ2ZId1S2
         WOWVfFN1m+BqoZqw+eSfHIY1IIZVNe+ve0Ww1qWWHEh+rRRK8vcnqYXQ5LmwcXA5SSNo
         i9C7lS781yMmkWzUifjTKxZ2sVDHE/5/i8faY5LRtq1w7Vf9ZykJtQ5Y3b+5baT0q0Nj
         yjlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828047; x=1797432847;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:cc:reply-to:to:from:subject:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qacswuxR4PtSXJekcYGjc3v4GjBcuYoawDFv/kxbdMQ=;
        b=Exk5Qjz4oEeJvO9Rduan+Pb5aX2afLQ6DrjbSNncAMAEm+Z95xgKhdvMC3u2hUyDQ+
         MB0aCZvURBin6kNdpgA+i7oGbKzi8Bzfp7AhwbbjCQKTvRsOyLJbdSzBFAZ0oeGjtVcQ
         tCPzqWY4XAgHBTukPjuvK/KSDgkIBQw3lM7hv+FKfcTmKIIQHIkog+DWEg/upJNYJzXf
         urzfxfLx8AYraHmf1vEZoxhawcws9G9I3/sdkixq2WTLEOwnLet8wXP003MAymFmXEpU
         asxDpoLrrqkDbqsIrKrilDw6pDZppr6smuq60S/NPSBlqEUUv16BOINNKMhJOIhhaDbj
         AEwA==
X-Gm-Message-State: APuU4Z9tDd2ImRBw7iUgtSlCRjqnEKHU1b0IeYzGMmapAvsDfLxLGwHb
	2fODtUNCJZ7CgIVWe8ypH0J5hoNJbHLf0IpMh4clu5RIIkpkG9Q5cfLpc9FoQCKEpNl6hWpr2r5
	KrPLd5hg=
X-Gm-Gg: AZFdTZdkQ17CPEF+O5ZikBU6dwPxtyD3b0eSI5FbIbrZQhTR3vocbg14Ybl/T7ZwkKr
	N7Xu9VIuQA3EkAy4MTjf/p+uqMsNoBZgYVSpyXNr0c6b+W4581HzngOKl2KIQXeHThoKOybyglN
	OSTXJkRx7aV8WANQQx7EGodrcARs7Nv9zLJ1M64gPbz2ADG9y5LKOSE4RVeDcflR13uwta1cdX8
	SxMz2PbAIJPn2k3vD20HW+XIltA7l9iWJwW2Jd6biM2RLWYuu/Z8T7UgJgun3BH7NLMmc990e/j
	rSGgF5eiVmlWt/KtnZLQDZdrriMQg33PO2eOmaCipo2MPzkjxmcsRqjq9L2uD2llgaauivGxaeh
	MikRhsMOVsGSbIWhiFwoeMSu7PdzZyf7vob9wzL2kifW2dIlB5QO+XWIejFyWxg7LFsil/mNFR7
	MMw9fCMjPO/p8PXkh3b18ca5bA3jbUAkO14OiK2zOD3OLFrKZzXWclF3vvA7Otx3lbljO/cP5/+
	WNUm7XLVvPcJdmUAZ+O6HPOQoMykxd3loTH1qfxHOyTIPtkMrGd0Juqfff9tT3LHLYiR6+SNyth
	K2ppkMDEoQ2y6D1GB2UjSbKvTKygKRrS4yNm4QRsbQTcmWpqGUNQCWABUTexsUk+uhcBT0Wprjk
	IfvoAQZw=
X-Received: by 2002:a05:6820:a78d:20b0:6f8:3d45:b469 with SMTP id 006d021491bc7-71c29bbe03cmr1684326eaf.86.1796828046612;
        Wed, 09 Dec 2026 06:54:06 -0800 (PST)
Received: from gitlab-scheduler.us-central1-a.c.linux-media-ci.internal (172.60.173.34.bc.googleusercontent.com. [34.173.60.172])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm2532904a34.6.2026.12.09.06.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:54:06 -0800 (PST)
Message-ID: <6b196b8e.622bb7eb.3b52a7.c74f@mx.google.com>
Date: Wed, 09 Dec 2026 06:54:06 -0800 (PST)
Subject: Re: media: dvb-usb: reject short SU3000 control messages
From: Patchwork Integration <patchwork@media-ci.org>
To: syzbot <syzbot@kernel.org>
Reply-To: linux-media@vger.kernel.org
Cc: Linux Media CI <media-ci@linuxtv.org>
In-Reply-To: <7bb4083a-73d4-444f-a15b-25b936126de0@mail.kernel.org>
References: <7bb4083a-73d4-444f-a15b-25b936126de0@mail.kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Dear syzbot:

Thanks for your patches! Unfortunately the Media CI robot detected some
issues:

# Test media-patchstyle:./0001-media-dvb-usb-reject-short-SU3000-control-mess=
ages.patch media style
/media-ci/test-media-patchstyle.sh: 49: rev: not found
/media-ci/test-media-patchstyle.sh: 49: rev: not found
/media-ci/test-media-patchstyle.sh: 56: rev: not found
/media-ci/test-media-patchstyle.sh: 56: rev: not found
ERROR: Commit d2ffc447cabb3a497d7f413403abd8793b348329 found in the stable tr=
ee, but stable@vger.kernel.org not in Cc:
WARNING: Non-standard signature: Assisted-by:
#45:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

ERROR: Unrecognized email address: 'Gemini:gemini-4-hydrogen Gemini:gemini-4-=
carbon Gemini:gemini-3.8-flash syzbot'
#45:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

total: 1 errors, 1 warnings, 20 lines checked

ERROR: Fails one or more mandatory checkpatch tests

# Test checkpatch:./0001-media-dvb-usb-reject-short-SU3000-control-messages.p=
atch checkpatch
WARNING: Non-standard signature: Assisted-by:
#45:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

ERROR: Unrecognized email address: 'Gemini:gemini-4-hydrogen Gemini:gemini-4-=
carbon Gemini:gemini-3.8-flash syzbot'
#45:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit descri=
ption?)
#45:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

total: 1 errors, 2 warnings, 0 checks, 20 lines checked



Please fix your series, and upload a new version. If you have a patchwork
account, do not forget to mark the current series as Superseded.

For more details, check the full report at:
https://linux-media.pages.freedesktop.org/-/users/patchwork/-/jobs/118581818/=
artifacts/report.htm .



Best regards, and Happy Hacking!
Media CI robot on behalf of the linux-media community.

---
Check the latest rules for contributing your patches at:
https://docs.kernel.org/driver-api/media/maintainer-entry-profile.html

If you believe that the CI is wrong, kindly open an issue at
https://gitlab.freedesktop.org/linux-media/media-ci/-/issues or reply-all
to this message.


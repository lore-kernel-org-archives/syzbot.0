Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797887353;
	b=hJSHPRV1ChnKl1o0CFvEuTd7s7GPNHtJAq03Inzj7RNe2wXxA1rnbfJae5qtlO2xrcMY
	 mSItftHbAEhQJBojocew5QaSu3Zzi7sw9PQpHBNP8rvSCzbcDEF5/IHxGCVSy0EsYgR9a
	 sFYjLOZ1y54DLLSlfwb4d1c9KfPmMCUYRGDCL74jEd4qLmKuWtguj7MHdy//69J1Pd2YU
	 Nt06pMGS0uWrlhrEvIIvqoykWG8MveIeUkFCr7NMtmFzIKPYdDteLlFLp30k/Cu7ZsdJ2
	 tO4LGv7R+Y/zJnh9yNk6GtjF2/XBMnoV5umQbP/uKWBWmaGpRZFjtAHjBfeqsX7gOCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887353;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:Subject:From:To:Reply-To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=EYcgRZtRip8Yo014rAJ1AzZ4xcPo/09IpgJ2uQXQn2s=;
	b=2P9hAQ04XvR38L1cYvzlNEzXNHlMSehYsIxZKXcxgxM2qfGRMdCLDGnQo7wxyzunoi+m
	 e/eo19POLrGOVoyXXwW7qmao4WM/j1SiijXkJpqtLm70KvLod+dW1O5fuSF7wGSxM+8PF
	 AyZL9fDz7u0d5cmiaGxH0u3hWUiQkx163HGYe+dWB2vPR/TznEGrm4bvV4+pusKrjAY7H
	 XbCAo2910/noX9kuDjf1Sfr11Yup9r0lnjlcl7lZfT+tHSe52z4pnTtVr0pPwCqndABVr
	 ZCdPvenzcn2VU58VFQS0bFV66f4DV2U8npyr+2lHi8rI/h45OU78/c/YavsLj56UukA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eztUHXGC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F05606A31A
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 21:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eztUHXGC
Received: by smtp.kernel.org (Postfix)
	id B89E51F000DB; Mon, 21 Dec 2026 21:09:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797887352;
	b=fpIGef4GSqjQbS0EbedmmBjixM2p2eRiIIpkWak2IHCo8yNFGodPFskrUNCXAwM08GGZ
	 PheErd708koKe2hemwFt7jj+q8zRTiqSiz0/Wt7ToC1QDcKy0iYLynXd1aQDvbR6Mgg+X
	 /+3pfslO7Vi92IajSzmKLCH5uyh+t/a9hbbXiFQvM+qN7de9d2Zhk4lJ/j64dkCAYRa5u
	 IaTeiOa7/mRTVCCiNRj7Qm+XrjnutOuiNnK/PZSKos/AfJA1S7CSnsfAoaUB0xN6HYDKS
	 qaipdMrpyZQD9fMMhtUj+cyNHl3emX9FYo+DDpvtXP6X7XrBEht4cu7toxF1uhRShZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797887352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Subject:From:To:Reply-To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EYcgRZtRip8Yo014rAJ1AzZ4xcPo/09IpgJ2uQXQn2s=;
	b=LyNkPPpK92FnVJUCeN4Jv188EO1k9XR0WzDig2TiJKgnounvDlO4+B0fJ49EwxKSJ5i1
	 9+gDwWCkaRN6EYzW8YZYjoZGfMOD4hMQaPpJ6V27/5MI6yOFZi3XN1SFr8NJRoRMIbUVb
	 lW03VB9249xaFqHWVZqgEsS5BsOD5CzJ9KBjZMq2I/VPiDtAOe520z2apw6QTf+grR0DF
	 TTnKUs9tng8w7X5PHdxEOjMXgx6eUtA1lWSwFzL1xDoJ5gXitZ+ar/3ByH5eVZ0ztyrPH
	 OYqaD4laNz9Ml5nZdRAdp3eRQnhaGu/2qcYK7mMysdpmiwkWhCSMjXVSqHsC7Gs579A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eztUHXGC;
	dmarc=none header.from=media-ci.org;
	spf=none smtp.mailfrom=ribalda.com;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3079E1F000D9
	for <syzbot@kernel.org>; Mon, 21 Dec 2026 21:09:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eztUHXGC
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 3079E1F000D9
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=media-ci.org
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=ribalda.com
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-7324cbf4783so126858eaf.2
        for <syzbot@kernel.org>; Mon, 21 Dec 2026 13:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ribalda-com.20260707.gappssmtp.com; s=20260707; t=1797887351; x=1798492151; darn=kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:cc:reply-to:to:from:subject:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYcgRZtRip8Yo014rAJ1AzZ4xcPo/09IpgJ2uQXQn2s=;
        b=eztUHXGC/f27djncE1MA6vIJ2h0wF0z51bJ5a+4gC1T7Di9ULdCI3kr/IdBQEvrc4u
         4mPuoErh9UNZdGIAMk6H7C7R0SlDLmCQTQNw5ud4OH1v7NHJLPUKc9WOlvIzAw7la1Z9
         gnQQR9g4HOcFpWN+bpn25+SKeCUxterAg/kIbpbqYSGzVU7CXJ65aDTH0F0BFX08enmY
         +a/apIRHP6cQ46rQ1Nfe/63FD0tgxfvQEOneHxuJqWx0+re46cZnHnRLuOnC9BgkQppY
         PZZXJletSn8v111UcK9/9b+dGLrSL5JoGYc0psUCKdi6IVxdrIAbBwY0lmI/7xVUmnwR
         Qsmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887351; x=1798492151;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:cc:reply-to:to:from:subject:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYcgRZtRip8Yo014rAJ1AzZ4xcPo/09IpgJ2uQXQn2s=;
        b=W75QNu7rUuPCRAfWKe/SRWIOjvGQXwjWAqFn09qekMT6Gzoa0XmjVcR/tVDPzxV/bD
         9ZcbJsi62zOdcAhNYZ+QcZiDUPuW6NEzlQ2uvnV8xWyOxPGOIYGHUsv5WVmdMVEnv2T1
         MHOWnDa2PBsKZAj0ZQGOZmCofdhuqweColRSfHCKrsTy46vxgLlwR6T/6UdcEx0Qn5DP
         EAUeILCwN+31zM6eCQYfiX5ZDoblHEKxondC1rXi9c1k5WP7oxjBXPkP1ut+mW52jqvF
         QBrJ/ls9hj7+RaO1YaK3rN9oLOrJIe613eP8HdkvvQ7pzte4NE9neH+JJ7QDlRyAAyJ2
         OEkA==
X-Gm-Message-State: AB4q+uGsz1VvJhyQATG7qKHJbmYF4Ad/75PQw646l4L1P0oVrB+pi8jH
	JsSw1TMywANUBR4f1uu8/cycRMvTvcDLcBhvAs93mjRCWRmA+X9Wse4xHngyHTq+XrLcrmZ0rkd
	dPRUI
X-Gm-Gg: AZFdTZd4ew3bDavR8k4gI8hQ6lhMShw2QWQAWvWyY3l1xdf6bXtqhbODs0EI7gXQHpf
	fE0rJ1unj41zTZVKDP59GNd3/cBT+XC4U/zg1tZOdvBpceCMPtS2cMYbIyHS8AYMDHkm4ql0P2x
	tX3RknpaSBlWRNx9lTZYivC+kY5Ur/nbr3lFgkDL2Y99qjx5hrmAmLYwynBLPEpTC6c/l7Hvmjw
	ElI+eXzZiU4sieLi6433TlOpW/h2rT1TC8XXAeCrDHEmsknLNGv7DVlrKmz9GMZjU+H8xj4ynOy
	2y6oUubllolHeltLazg1gFHlkAql8iOuQMDumzT7uB711TDoVhKCpDN331HtnvWyo74cxb5K/75
	EmFGrVuk5ccxeIGSIz1LOBBgO1bEj8fW4xDyflY0yyWXKFBRLZiznEL4ZZQcGhVgEUW9W2fWoQ1
	mSoUahF1vOWXvO7Nt7GibDEg7LcYkOP32f8SbfF02snNjT/iDYWqFraQWPqPVA07GBdP9lGMyYi
	+/72nIDz70fxsU++LJvOZOCVs3vCP9j5HxZMHKQ8vptzZtvMoRaZnqiaRP5fEUyQ+MSbMT+9YxA
	j5laqvA4/e7zD9pZ0ZESlDMefXsMgvFKTtklDFyEKVB8f7PXm4UseHmPQDvcelYGBsJuT3bdtHV
	9ay2kpKsPWsLCdsckNg/YvaJbTyNa
X-Received: by 2002:a05:6820:4a14:b0:725:ffb1:facf with SMTP id 006d021491bc7-72ecea2ba9amr4808022eaf.90.1797887351081;
        Mon, 21 Dec 2026 13:09:11 -0800 (PST)
Received: from gitlab-scheduler.us-central1-a.c.linux-media-ci.internal (172.60.173.34.bc.googleusercontent.com. [34.173.60.172])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm6449994eaf.5.2026.12.21.13.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:09:10 -0800 (PST)
Message-ID: <6b299576.df2dc1bf.326944.d672@mx.google.com>
Date: Mon, 21 Dec 2026 13:09:10 -0800 (PST)
Subject: Re: media: az6007: Fix mutex lifetime and validate I2C transfers
From: Patchwork Integration <patchwork@media-ci.org>
To: syzbot <syzbot@kernel.org>
Reply-To: linux-media@vger.kernel.org
Cc: Linux Media CI <media-ci@linuxtv.org>
In-Reply-To: <4a48a439-1b2a-4d2f-83de-5a36a280c100@mail.kernel.org>
References: <4a48a439-1b2a-4d2f-83de-5a36a280c100@mail.kernel.org>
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

# Test media-patchstyle:./0001-media-az6007-Fix-mutex-lifetime-and-validate-I=
2C-tra.patch media style
/media-ci/test-media-patchstyle.sh: 49: rev: not found
/media-ci/test-media-patchstyle.sh: 49: rev: not found
/media-ci/test-media-patchstyle.sh: 56: rev: not found
/media-ci/test-media-patchstyle.sh: 56: rev: not found
ERROR: Commit a2c35d346d9e9555db930f9035d0e628bf7f3393 found in the stable tr=
ee, but stable@vger.kernel.org not in Cc:
WARNING: Non-standard signature: Assisted-by:
#30:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot

ERROR: Unrecognized email address: 'Gemini:gemini-4-hydrogen Gemini:gemini-3.=
8-flash syzbot'
#30:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot

total: 1 errors, 1 warnings, 90 lines checked

ERROR: Fails one or more mandatory checkpatch tests

# Test checkpatch:./0001-media-az6007-Fix-mutex-lifetime-and-validate-I2C-tra=
.patch checkpatch
WARNING: Non-standard signature: Assisted-by:
#30:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot

ERROR: Unrecognized email address: 'Gemini:gemini-4-hydrogen Gemini:gemini-3.=
8-flash syzbot'
#30:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot

total: 1 errors, 1 warnings, 0 checks, 90 lines checked



Please fix your series, and upload a new version. If you have a patchwork
account, do not forget to mark the current series as Superseded.

For more details, check the full report at:
https://linux-media.pages.freedesktop.org/-/users/patchwork/-/jobs/119952176/=
artifacts/report.htm .



Best regards, and Happy Hacking!
Media CI robot on behalf of the linux-media community.

---
Check the latest rules for contributing your patches at:
https://docs.kernel.org/driver-api/media/maintainer-entry-profile.html

If you believe that the CI is wrong, kindly open an issue at
https://gitlab.freedesktop.org/linux-media/media-ci/-/issues or reply-all
to this message.


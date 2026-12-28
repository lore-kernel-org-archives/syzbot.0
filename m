Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798453148;
	b=ztimLqAxS2xIInjkaJpBRR9ttEUgRHiiEIOKA7ZCwNuRtkIcFzlJYp7kr9t16OxefsbA
	 HJ+KJtpT8QcbLUqECng/U78fqD1Tpp3KloWbPyCT1MGquBDj4Q2fRqtrV4OxwEBOrfSTs
	 ULRQyjcZudMKtiJ3We3AvaJwxMb2hZ3KrFdiq0OWRxA8B6HEJ2ViytX2YPbAeA6k8XMdf
	 wfvoJ/C2s0zBC+OUEI4NHL8EYwIgWs4WB1XwfS6PKv+/E1RMlmVxhmzEaIh0S19rUzmvr
	 qCeBPI+p3qUkhxLoQmxpUg8JY0fS9iK7IkT/KDIFUs1pkTukWPNlks4c0gbH7W5+Oiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453148;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:Subject:From:To:Reply-To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=CGNT7N6Q2H/KshA36AG8AdnbwNmL4tF+KPa8TXcu/1Y=;
	b=VXBC3Mlw3ueANNYgOo35XUbsmgSxA6Bo+qhOLEEfZvD5D9MB2itADRh5W8uCzGLhKo6D
	 McZcqxAfpyegOhYedAbhSMOWfqHkUMtje+sUU8x7OFTb+OHisioLYbsCvE3Iw9WFmsDdY
	 E4SfNKsMAFKcpXzN/JNPYbWmpeumr42siy+n3xWG+sDzwVbtBFHfv0IccyB7KfYe5r6Z/
	 2Oj/bW1XqZ0yv/O8zbnfYRTbAfKsGYUtJT6j7XX9PWhTWZtXOZFYTUlh4tMdRqe2yyIOF
	 BJ4nH/yPDtmDa4j3kKtpP664XQypjZgxcGQJruOz3cOxiSnNjt+UXx1jouroGqXmJEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KF0kRORq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231F2606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 10:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KF0kRORq
Received: by smtp.kernel.org (Postfix)
	id ECE8F1F000DA; Mon, 28 Dec 2026 10:19:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798453147;
	b=r7nAXzu8laZIM2TCDIM/U183R/5ieqF/hnZ6M9VPKpQzlzKru8iUHZsyYIV1U7qIpz1+
	 gkQePBB6wZNXJQnZrhpT3G7wgmG/h5aS10yHkeL9C+jlC6dhUp4byobbdDtS4b5r2eQda
	 uubFSx2Ib2eqW7iFJKzYVx72aa1+c0D7ECAD1S4uCwAE/2NWlivqk7zclhfDpYP+eV3kd
	 GByTktqFHfDSV/SptuWBRQIMHNUJjjVnH2glYcxOo9EyFr2UdWWH6uU8RrzzsR82YQBjk
	 caNAO1H/TTcS9ypQ/xFAzbCQ9S86+q4+5qizGkHBgSEXLmOWbadncd2Rqy/shtnezgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798453147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Subject:From:To:Reply-To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CGNT7N6Q2H/KshA36AG8AdnbwNmL4tF+KPa8TXcu/1Y=;
	b=I+KKPr3dvT0xRxfwuD4m9/sdVDpZlxTO2ZLsH09muR8tQ4KXiFHAhbUMxbjg8uA2urXx
	 PsU5Ud7Uk9FiSktZU2sKs1YDDDNcoFpuEICr1TfphiKFTnERxPjsDtn7nozePwB0B2Llw
	 dHzfpWUptGql1M4JESc8gs8pBPDPBqz2ZwFPROjGjSUiK11v0zem9qMIEGKeg4vKie1J+
	 YH1TnaUqzdgwDFdi18YF12DeJFRCmF2X3vCD61rYNbu7JHQasipAL5kj5hLjzIiTk8KKW
	 quG9awy7E2edcSsmMBVuJLE5ECSqag55FXcpJRNtKd1vGX9vq1wG7HzCvBx59tGcWKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KF0kRORq;
	dmarc=none header.from=media-ci.org;
	spf=none smtp.mailfrom=ribalda.com;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F5EC1F000D9
	for <syzbot@kernel.org>; Mon, 28 Dec 2026 10:19:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ribalda-com.20260707.gappssmtp.com header.i=@ribalda-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KF0kRORq
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4F5EC1F000D9
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=media-ci.org
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=ribalda.com
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so3199388eaf.2
        for <syzbot@kernel.org>; Mon, 28 Dec 2026 02:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ribalda-com.20260707.gappssmtp.com; s=20260707; t=1798453146; x=1799057946; darn=kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:cc:reply-to:to:from:subject:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CGNT7N6Q2H/KshA36AG8AdnbwNmL4tF+KPa8TXcu/1Y=;
        b=KF0kRORqAbjAIWiJ6gYrYeTfkvdB2JiDghTLKHGER9WJNZkJXTFz/PvCEOdImOHqo+
         EAmf4LpWSsUK8P8M3TkvF068oFYrT7rdPiW6E3VuPWmKDWuI6TYXl3EfTZBxSHBkz+hp
         MQDbxkwTngdJOiVUjqIQDcN7MAwJcK/cC1tf4yPqP/3BafdAyNJWI5FFtAqJwnno4HjG
         BNEsXlA7/UiL6NFLFpbjjGTv21RBhFz65eXruMMb62KKrovgHRrYJ1Ob7OV5TLjDDQgr
         w5cFvEq8AdRjJLcABelzTKg+Mu8FXr/BYeeR08WvO8jOre4s12tFt5Zucy4sByIa5Y3K
         bZeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453146; x=1799057946;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:cc:reply-to:to:from:subject:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGNT7N6Q2H/KshA36AG8AdnbwNmL4tF+KPa8TXcu/1Y=;
        b=QDQqVc11ltDRb4I9NfAoDl+cQJayf5bPri0Ia7b0BRfZ/y9nozQa0bP7zODIbGG4Hb
         4PyqK0Itl7ljPE4cXL1hajRp3FsXRFHgKgj0neQ0GdE9cx0Fep0H5DWO3vulQmslwgMJ
         pPqrYm+W5XPGeDv83SGsIjfHC7mzKMHPn/2xDBEVcCxG5yqU5Xqf5FDnx1ukN9g+PPxB
         y60sg73IhUOZdbpP/Wq2IuIHtyLqcxX2v2OF8Pff69Im+bggrlYV/0hcPMlIQpqegwAd
         +qpVYAaSzO1V2eOHdyPLBiKjwIHsq2qvdwwKHDNsnintkyT+h5a/avof6keYxAaHGyqJ
         nsvQ==
X-Gm-Message-State: AB4q+uFLbyJAqE8IxOeikmhlxZUYeLDLdmEgnfwX0XYaLYKGrOjF7Y/+
	BLMdCNQhCyvdOovTDL9d6/c4haJiyPlr4Pi5MOW8dNbDMCVNx/a2SkHOW2+BWYCx++6PxiFPsmh
	m3Wdm
X-Gm-Gg: AZFdTZcyxXiJVK2AvpmnlI2mLTOs0bbcto7inln5hoxg/YMyfej0V2PinfaFuMNOtj1
	V7ChOpBI0gJIkKly92yto1j+SNKfVR54IGyRHm4TCIlWa7TcWypshjFUaHY6SCtMkQbwAC1YLBc
	ZOVHN8Xq/kSmH0OUOFp2QDNSqODfJoCz241pH9fYgp3C5e9w9V4umHHxRAQvrak0F+i4NdiA3f+
	3apRSmqVrSpfgbdlk1clDdMUoBZ9HK+cmhvrowY7CmM/GpiBiTzIkULSCRQG7x21rOiFsdTAW6d
	8fc8uBDuz+P2ILS31vB1QLi8Vlf8XO+4mbGtom19TNfcGwCdo05KMopVbwm4+w2m/cy1jkx/bUb
	cVJOaWlF2yhqV8wmkv3UW8tLmUC5N4tVrGQHVd1EVU6jwGj3ARks8fmckVhZsDaVpo7WxKz0zDX
	HkKk5hO7Hhq6RvrE/+1aiBaslkDlc/c4a5Cmk8AXQDBEKRxBHsN1tNheWV6ZGKbu3h8kCOHR/El
	7i3/zw5aE0hc/iJc127cLKkXDEcWWA1s3PRgjU/uFBkCK1yce9MMoeO4ryAqPuDO57aQmMOXEaC
	Ko8KYtwTbh/RbQZ+hoW02JU5yAhOJczLrOx2+3F93FK2DxtdMhrF3K2jJgGWf/hUejL+/hAkZKB
	p3XJsJo4E6j6euDCMXDBPU0qBeB46mA==
X-Received: by 2002:a05:6820:a29c:20b0:72f:5928:e2fa with SMTP id 006d021491bc7-73ac505c49dmr10398292eaf.38.1798453146125;
        Mon, 28 Dec 2026 02:19:06 -0800 (PST)
Received: from gitlab-scheduler.us-central1-a.c.linux-media-ci.internal (172.60.173.34.bc.googleusercontent.com. [34.173.60.172])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm12253006fac.8.2026.12.28.02.19.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:19:05 -0800 (PST)
Message-ID: <6b323799.a4980d0f.2954c9.f1ff@mx.google.com>
Date: Mon, 28 Dec 2026 02:19:05 -0800 (PST)
Subject: Re: media: dvb-core: fix dangling feed->ts pointer on start failure
From: Patchwork Integration <patchwork@media-ci.org>
To: syzbot <syzbot@kernel.org>
Reply-To: linux-media@vger.kernel.org
Cc: Linux Media CI <media-ci@linuxtv.org>
In-Reply-To: <ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org>
References: <ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org>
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

# Test media-patchstyle:./0001-media-dvb-core-fix-dangling-feed-ts-pointer-on=
-start.patch media style
/media-ci/test-media-patchstyle.sh: 49: rev: not found
/media-ci/test-media-patchstyle.sh: 49: rev: not found
/media-ci/test-media-patchstyle.sh: 56: rev: not found
/media-ci/test-media-patchstyle.sh: 56: rev: not found
ERROR: Commit 1cb662a3144992259edfd3cf9f54a6b25a913a0f found in the stable tr=
ee, but stable@vger.kernel.org not in Cc:
WARNING: Non-standard signature: Assisted-by:
#33:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

ERROR: Unrecognized email address: 'Gemini:gemini-4-hydrogen Gemini:gemini-4-=
carbon Gemini:gemini-3.8-flash syzbot'
#33:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

total: 1 errors, 1 warnings, 36 lines checked

ERROR: Fails one or more mandatory checkpatch tests

# Test checkpatch:./0001-media-dvb-core-fix-dangling-feed-ts-pointer-on-start=
.patch checkpatch
WARNING: Non-standard signature: Assisted-by:
#33:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

ERROR: Unrecognized email address: 'Gemini:gemini-4-hydrogen Gemini:gemini-4-=
carbon Gemini:gemini-3.8-flash syzbot'
#33:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit descri=
ption?)
#33:=20
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot

total: 1 errors, 2 warnings, 0 checks, 36 lines checked



Please fix your series, and upload a new version. If you have a patchwork
account, do not forget to mark the current series as Superseded.

For more details, check the full report at:
https://linux-media.pages.freedesktop.org/-/users/patchwork/-/jobs/120322368/=
artifacts/report.htm .



Best regards, and Happy Hacking!
Media CI robot on behalf of the linux-media community.

---
Check the latest rules for contributing your patches at:
https://docs.kernel.org/driver-api/media/maintainer-entry-profile.html

If you believe that the CI is wrong, kindly open an issue at
https://gitlab.freedesktop.org/linux-media/media-ci/-/issues or reply-all
to this message.


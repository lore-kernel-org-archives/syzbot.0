Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798373512;
	b=u2OWsIYfWiW63K7/mONYorl7tcN8TfbJ5Lp4n7jBta8mQDfiAczn1QkZ1WHEBvbPZVnL
	 jbezgXto4CawZk57l2PwMFf10YXBx5nSu5VkSct5mUTFtQasABC3NJ6qTwvui3Qo8l/6c
	 yQykIXHEr+mpqz4HVlqaBJPgxpAVTq1rFIXSoxX6Dm//u7z7tVfphE7QYE4YiB4s3d/HM
	 cMi4sjjJXoJPm+7OxF/Tqk/4lgMpkyAyImZ7izoARYqCz4z9txPnQMnZQvMvMsw8KPSDf
	 SjFguqHGm78qcl2cwbZSL3nbW+0uCFBLoapJszM1fFthARRcKHcH10UxsCksoLFGzEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BsTE7lTKEooawJJ3CfNRPbgbj65x9R/c0u80HcCMK4I=;
	b=PdBDfnG6/CXvrymzaI8ilCcyquLmApg+VOlq/uLlz4APD05BFbwH3ZJad+vyPUdjXh9x
	 7mES5itllu7Mq094e0QdH8dt3e4r3Bf/xlMISVGCYvOoKxUMOckMYUHK5BiMTQXQOYLdP
	 msP692zilDPnaDi3Q/LG96fLZcByJmfHMBY0N4b5IhrSTUOfO6wmTpEvRY4Ph8NvUxkqa
	 Z56wxGX84xP1BYlWhgmI+XIh3aZSJmOyjBJS6FSp7nmcj+0WTZOcjEb4m99IEGkZypopj
	 YMu16X/mb206ImALqlpG4n4xmvTFp38pkcZ+a5i2yCKMIc6xqlUaWnQCzJFuEsueC7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aJH+0hVH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E31606A31A
	for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 12:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aJH+0hVH
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-865799869e1so3215007a34.3
        for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 04:11:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798373511; cv=none;
        d=google.com; s=arc-20260327;
        b=Bh/P/cKzYn+IM3TIs1LtG1qvG2HO4fqxiR5YpVR1N29scrpWjD2FELmaT/WZ8DDHXK
         ZlpW8UnbYiKnV+uoTU/oQH4IBJeWjoPameSf3uS8vfSAn4nPQ3piz56+OMmqgkAFbewQ
         dud+beM7sF0J3CV0n3UvdnZLRc1yJRBCiuSLwwKkUaMTFIdUGoWof7wjKKMLFPkA63uE
         L1DbSSy/vWOz8yLBHcx0PwxmAqR0ndYF2lhk6t1x6d2mquv1GtkqB3re8oDd0RhWfua1
         m2bzLH56+/g/TrwBfNDA9PABYOefrMQwvY1YGUpsFGLbIAf/P7Si7xwLfhAs7/fzZGRO
         Wy4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BsTE7lTKEooawJJ3CfNRPbgbj65x9R/c0u80HcCMK4I=;
        fh=ipRSyuWgTw1JNWWW3A2iOcEZl8IXWFDTbnwRwW6muM0=;
        b=aDjWccW+aY535gB4MaRCpse5FZ19K1pqfvVmqoG/pgh21+D611W39i/3yUHBv3y5Tp
         Rzh410BRaZAlQEVMBgsxtebNwJDXmUZgVX1Fzbdl6kSX/CiDrjsvhkLkt4vV12957IMA
         VAISz79QjoOqt+B55DlPemSIKF8OJEHQUsEEBEe4U0GiRjAd8IIDVdtFLBWRqTeMMyHr
         KrX1eyjXVeIF1CD+PeMzXtgYOPCPwsbZ4zZjuoPAqns52f2QilhyZherRXe/26EuySyx
         JDwN9brU8n/DVQbZ7B1WaAT9H4uF9Nm6pWExOko39mwrhPsyS1cYE4kL6+eXBWP9utX1
         ON/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798373511; x=1798978311; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BsTE7lTKEooawJJ3CfNRPbgbj65x9R/c0u80HcCMK4I=;
        b=aJH+0hVHB/kONcWGqdyt0cXlV1Mo5j2HYlD7IVW7vSi7ZWi9ssyXn+W1HpHUJXcFvL
         GAYBUuSXwVOdYH3W7dojGHdATu/66Yawakk/orWSNCMgOE9V6J1jxK8bNTWKE3FOoUkM
         1m/EK0Ql2iZneZcmIVh+lnsEWx+5JlmS7ozybEg09uXKwybv2/L/HBNJ4EG6w/7z/EW2
         1+NauvHXw8WAyLFXzVtRdAWaqCp6xl0L5vGE5ni6L+9ZUULQhZKaY/3fHTDW4TWOptet
         1PAKDDYcHQA4gBDFQRyE4uEu4DhYlXUY/RfNJ/kn1l60mQj7+sYHxjdZlBl+fibfYg6a
         5Unw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373511; x=1798978311;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BsTE7lTKEooawJJ3CfNRPbgbj65x9R/c0u80HcCMK4I=;
        b=sRSKdl+fyNtS7stdjrkjT/iKjMgEK4PVjkSNorpHneQi4l071KDhLvegfwbeHfRTZ5
         03aWHPbztNx+ONIpDmNPinYKbKFkCh/RW1ukwvAL+Poi6o/A8TkAe25ubUzJrYgnRxJt
         zNKRm+sRm/EIxD5wyMuD1cjzvl6euym/QT3NgrJSuNnhw1BYRjCl6YxtdZVHRTAnQo0X
         5lHi/xdSHN55tcIV7nwXr3nw4poNrZuCL9VCFapvuWv7Yq3rjh9uFlYIptz7Hi/Ctpis
         o0yCzNmxY/Xj+Q0SmmR60S41XgxVpPG/vzyBDxJYXVTmiiffExTmPOzPGbr5OdF4Ta8u
         UTtA==
X-Forwarded-Encrypted: i=1; AL+hErFkqrULzuMjlFwDH6qTn4sHMa/Fc19lNa/2+NEU4Mloqq/UadCQac0fgOLG+s5AutqN0SSj/Wc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWbPQ1NSQB6Rjqwd/7oyZFQr+7f7hRNmq0i1wiYvAwaSF0NUhq
	kHZMZSHEY4TqguwWisD3wXMwIzlpoM8S9hdhLQbc2HbdGqqeSaXJUgUl9PZvR3LiHORQntdcYRT
	jwsv54CZphnFzD2bdyrg1YwpAoLh2kZsa92HBBhBN
X-Gm-Gg: AZFdTZfFApDUepXSH3DLLb+jw2ILa3+HgNDb3j8cwJ8uQdUr2dtJxI5wxjXCjGKlvts
	KsQhD5SzctaTU11puLoZFWk/OjXyW1JEYPuWmB/i8b6l1fOUVzN7bsKgXvQmNA9HI5pkca5aMYt
	TwpsXZz6rAdGWyD0MOyDRqTZnWCP7B6iUN/juBJAi47d4Ewgn7EHwn1GmSp4D22vNiEubBnmKIX
	34dx6lXpk0M1HALQPubFe7ZYba0wjS7slUMHAWXG1iuPcfweOIKFK5ur8WL0gwVTx4foEq/ZyTv
	MfRTBHrRTyfOgzj4JRwD4Ogfcs5vaQwzgu+iB0UgIDRYPRhzYiNScSU+qiyk4wEb18eLRu5XaDK
	rT7R/xuTXCl3IQwSqMEN1k2JdpprLMdjZOofEaVXF2ch/raanFlGeLAvGYyFUJGMNW7CWt79w9B
	WZRM+/Rn8Fm2SX1AFN18NSxo8HBkd2iSSeabXEUPclwdePDatoXM1U1Z8WRX3cBYepSvXO
X-Received: by 2002:a05:6830:6410:b0:866:c99a:e2c9 with SMTP id
 46e09a7af769-866c99ae707mr6977136a34.23.1798373510771; Sun, 27 Dec 2026
 04:11:50 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CANp29Y5c7ZrAancrScosbYCc2tbwVg1qs76FwqcqyWQO_bspuQ@mail.gmail.com>
 <6475b06e-0c8f-490b-b10a-1ececf079072@mail.kernel.org>
In-Reply-To: <6475b06e-0c8f-490b-b10a-1ececf079072@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sun, 27 Dec 2026 13:11:39 +0100
X-Gm-Features: Aa3M54rFC9r6OGkMwBynMbpPfraqdKlCyoqv9I7sSczwrvKqe2n3D0KiD0PiKQk
Message-ID: <CANp29Y43+wku2pZiPoqPb3BW+1yLS3dFBn4u0-RDUGC0yyvwsw@mail.gmail.com>
Subject: Re: [PATCH RFC] USB: serial: ti_usb_3410_5052: zero-initialize ti_uart_config
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 11:08=E2=80=AFAM syzbot <syzbot@kernel.org> wrote:
>
> > Drop these from the description, they are already included below.
> Only Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2") is included in the tags
> below; Cc: stable@vger.kernel.org is not present there (or in the
> headers).
>
> Should Cc: stable@vger.kernel.org be dropped as well, or kept in the
> trailer block?

Drop it

>
> --
> This reply was generated by an AI model.
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
